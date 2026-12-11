package com.budgetly.api.repository;

import com.budgetly.api.document.FamilyMemberDocument;
import java.util.List;
import java.util.Optional;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

/** Persistence for users' memberships in family groups. */
@Repository
public interface FamilyMemberRepository extends MongoRepository<FamilyMemberDocument, String> {
  /** Returns every membership of the family, regardless of status. */
  List<FamilyMemberDocument> findByFamilyGroupId(String familyGroupId);

  /**
   * Active members of a family ordered by join time ascending, so the earliest joiner is at index 0
   * — used to pick an admin successor.
   */
  List<FamilyMemberDocument> findByFamilyGroupIdAndStatusOrderByJoinedAtAsc(
      String familyGroupId, String status);

  /** Finds one user's membership in a family. */
  Optional<FamilyMemberDocument> findByUserIdAndFamilyGroupId(String userId, String familyGroupId);

  /** Returns every family membership of the user. */
  List<FamilyMemberDocument> findByUserId(String userId);

  /** Whether the user has any membership in the family. */
  boolean existsByUserIdAndFamilyGroupId(String userId, String familyGroupId);

  /** True only when the user has an ACTIVE membership in the family. */
  boolean existsByUserIdAndFamilyGroupIdAndStatus(
      String userId, String familyGroupId, String status);

  /** Removes every membership of the family. */
  void deleteAllByFamilyGroupId(String familyGroupId);
}
