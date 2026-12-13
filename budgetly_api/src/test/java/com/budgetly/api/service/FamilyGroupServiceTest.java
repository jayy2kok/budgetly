package com.budgetly.api.service;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

import com.budgetly.api.document.FamilyGroupDocument;
import com.budgetly.api.document.FamilyMemberDocument;
import com.budgetly.api.document.UserDocument;
import com.budgetly.api.generated.model.FamilyGroup;
import com.budgetly.api.generated.model.JoinFamilyRequest;
import com.budgetly.api.repository.CategoryRepository;
import com.budgetly.api.repository.FamilyGroupRepository;
import com.budgetly.api.repository.FamilyMemberRepository;
import com.budgetly.api.repository.MessageRepository;
import com.budgetly.api.repository.TransactionRepository;
import com.budgetly.api.repository.UserRepository;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.Collectors;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/** Unit tests for {@link FamilyGroupService}'s per-user membership invariants. */
class FamilyGroupServiceTest {

  private static final String USER_ID = "user-1";

  private final Map<String, FamilyGroupDocument> families = new ConcurrentHashMap<>();
  private final List<FamilyMemberDocument> memberships = new CopyOnWriteArrayList<>();
  private final AtomicInteger familySequence = new AtomicInteger();

  private FamilyGroupRepository familyGroupRepository;
  private FamilyMemberRepository familyMemberRepository;
  private UserRepository userRepository;
  private FamilyGroupService service;

  @BeforeEach
  void setUp() {
    familyGroupRepository = mock(FamilyGroupRepository.class);
    familyMemberRepository = mock(FamilyMemberRepository.class);
    userRepository = mock(UserRepository.class);
    service =
        new FamilyGroupService(
            familyGroupRepository,
            familyMemberRepository,
            mock(CategoryService.class),
            userRepository,
            mock(TransactionRepository.class),
            mock(CategoryRepository.class),
            mock(MessageRepository.class));

    UserDocument user =
        UserDocument.builder()
            .id(USER_ID)
            .googleId("google-1")
            .displayName("Unit User")
            .email("unit@fam.com")
            .build();
    when(userRepository.findById(USER_ID)).thenReturn(Optional.of(user));

    when(familyGroupRepository.save(any(FamilyGroupDocument.class)))
        .thenAnswer(
            invocation -> {
              FamilyGroupDocument group = invocation.getArgument(0);
              if (group.getId() == null) {
                group.setId("fam-" + familySequence.incrementAndGet());
              }
              families.put(group.getId(), group);
              return group;
            });
    when(familyGroupRepository.findById(any(String.class)))
        .thenAnswer(invocation -> Optional.ofNullable(families.get(invocation.getArgument(0))));

    when(familyMemberRepository.save(any(FamilyMemberDocument.class)))
        .thenAnswer(
            invocation -> {
              FamilyMemberDocument member = invocation.getArgument(0);
              if (member.getId() == null) {
                member.setId(UUID.randomUUID().toString());
                memberships.add(member);
              }
              return member;
            });
    when(familyMemberRepository.findByUserId(any(String.class)))
        .thenAnswer(invocation -> new ArrayList<>(memberships));
  }

  @Test
  void concurrentFirstLoginsCreateSingleFamily() throws Exception {
    CountDownLatch firstLookupEntered = new CountDownLatch(1);
    CountDownLatch releaseFirstLookup = new CountDownLatch(1);
    AtomicInteger lookups = new AtomicInteger();

    // Pause the first caller's read, so a second caller is forced to
    // interleave with the auto-create unless the per-user lock serialises it.
    when(familyMemberRepository.findByUserId(USER_ID))
        .thenAnswer(
            invocation -> {
              List<FamilyMemberDocument> snapshot = new ArrayList<>(memberships);
              if (lookups.incrementAndGet() == 1) {
                firstLookupEntered.countDown();
                assertThat(releaseFirstLookup.await(10, TimeUnit.SECONDS)).isTrue();
              }
              return snapshot;
            });

    ExecutorService executor = Executors.newFixedThreadPool(2);
    try {
      final Future<FamilyGroup> first = executor.submit(() -> service.getMyFamily(USER_ID));
      assertThat(firstLookupEntered.await(10, TimeUnit.SECONDS)).isTrue();

      CountDownLatch secondStarted = new CountDownLatch(1);
      final Future<FamilyGroup> second =
          executor.submit(
              () -> {
                secondStarted.countDown();
                return service.getMyFamily(USER_ID);
              });
      assertThat(secondStarted.await(10, TimeUnit.SECONDS)).isTrue();
      // Let the second caller reach the service and block on the user monitor
      // before the first caller finishes auto-creating its family.
      Thread.sleep(150);
      releaseFirstLookup.countDown();

      FamilyGroup firstResult = first.get(10, TimeUnit.SECONDS);
      FamilyGroup secondResult = second.get(10, TimeUnit.SECONDS);

      assertThat(secondResult.getId()).isEqualTo(firstResult.getId());
      assertThat(families).hasSize(1);
      List<FamilyMemberDocument> active = activeMemberships();
      assertThat(active).hasSize(1);
      assertThat(active.get(0).getFamilyGroupId()).isEqualTo(firstResult.getId());
    } finally {
      releaseFirstLookup.countDown();
      executor.shutdownNow();
    }
  }

  @Test
  void getMyFamilyWithDuplicateActiveMembershipsReturnsMostRecent() {
    seedFamily("fam-old", USER_ID, Instant.now().minusSeconds(120));
    seedFamily("fam-new", USER_ID, Instant.now().minusSeconds(5));

    FamilyGroup family = service.getMyFamily(USER_ID);

    assertThat(family.getId()).isEqualTo("fam-new");
  }

  @Test
  void joinFamilyByCodeDetachesEveryPriorActiveMembership() {
    final FamilyGroupDocument legacyA =
        seedFamily("fam-a", USER_ID, Instant.now().minusSeconds(120));
    final FamilyGroupDocument legacyB =
        seedFamily("fam-b", USER_ID, Instant.now().minusSeconds(60));
    FamilyGroupDocument target = seedFamily("fam-target", "other-user", Instant.now());
    target.setInviteCode("JOINME");
    target.setInviteCodeExpiresAt(Instant.now().plusSeconds(3600));
    families.put(target.getId(), target);
    when(familyGroupRepository.findByInviteCode("JOINME")).thenReturn(Optional.of(target));

    service.joinFamilyByCode(USER_ID, joinRequest("JOINME"));

    List<FamilyMemberDocument> active = activeMemberships();
    assertThat(active).hasSize(1);
    assertThat(active.get(0).getFamilyGroupId()).isEqualTo(target.getId());
    assertThat(
            memberships.stream()
                .filter(m -> m.getFamilyGroupId().equals(legacyA.getId()))
                .map(FamilyMemberDocument::getStatus)
                .collect(Collectors.toList()))
        .containsExactly("REMOVED");
    assertThat(
            memberships.stream()
                .filter(m -> m.getFamilyGroupId().equals(legacyB.getId()))
                .map(FamilyMemberDocument::getStatus)
                .collect(Collectors.toList()))
        .containsExactly("REMOVED");

    // The orphaned personal families must no longer be returned by getMyFamily.
    assertThat(service.getMyFamily(USER_ID).getId()).isEqualTo(target.getId());
  }

  private List<FamilyMemberDocument> activeMemberships() {
    return memberships.stream()
        .filter(m -> USER_ID.equals(m.getUserId()))
        .filter(m -> "ACTIVE".equals(m.getStatus()))
        .collect(Collectors.toList());
  }

  private FamilyGroupDocument seedFamily(String id, String userId, Instant joinedAt) {
    FamilyGroupDocument group =
        FamilyGroupDocument.builder()
            .name("Family " + id)
            .avatarInitial("F")
            .createdByUserId(userId)
            .createdAt(joinedAt)
            .build();
    group.setId(id);
    families.put(id, group);
    FamilyMemberDocument member =
        FamilyMemberDocument.builder()
            .id(UUID.randomUUID().toString())
            .userId(userId)
            .familyGroupId(id)
            .role("ADMIN")
            .status("ACTIVE")
            .joinedAt(joinedAt)
            .build();
    memberships.add(member);
    return group;
  }

  private JoinFamilyRequest joinRequest(String inviteCode) {
    JoinFamilyRequest request = new JoinFamilyRequest();
    request.setInviteCode(inviteCode);
    return request;
  }
}
