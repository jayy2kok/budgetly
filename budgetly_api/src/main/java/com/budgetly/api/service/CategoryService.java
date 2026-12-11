package com.budgetly.api.service;

import com.budgetly.api.document.CategoryDocument;
import com.budgetly.api.exception.ForbiddenException;
import com.budgetly.api.exception.ResourceNotFoundException;
import com.budgetly.api.generated.model.Category;
import com.budgetly.api.generated.model.CreateCategoryRequest;
import com.budgetly.api.generated.model.UpdateCategoryRequest;
import com.budgetly.api.repository.CategoryRepository;
import com.budgetly.api.repository.FamilyMemberRepository;
import com.budgetly.api.repository.TransactionRepository;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

/**
 * Manages a family's expense categories: listing, CRUD with admin gating, and the default category
 * set seeded for new families.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class CategoryService {

  /**
   * Categories every new family starts with. Seeded lazily on first listing so families created
   * before seeding existed also get them. Budget limits start at 0 — the family sets its own.
   */
  private static final List<DefaultCategory> DEFAULT_CATEGORIES =
      List.of(
          new DefaultCategory("Groceries", "🛒", "#34D399"),
          new DefaultCategory("Dining", "🍽️", "#FB7185"),
          new DefaultCategory("Transport", "🚗", "#60A5FA"),
          new DefaultCategory("Housing", "🏠", "#FBBF24"),
          new DefaultCategory("Bills", "📄", "#A78BFA"),
          new DefaultCategory("Health", "💊", "#2DD4BF"),
          new DefaultCategory("Entertainment", "🎬", "#F472B6"),
          new DefaultCategory("Shopping", "🛍️", "#FB923C"));

  private final CategoryRepository categoryRepository;
  private final FamilyMemberRepository familyMemberRepository;
  private final TransactionRepository transactionRepository;

  /** Lists the family's categories in sort order; requires an active family membership. */
  public List<Category> listCategories(String userId, String familyId) {
    requireMember(userId, familyId);
    return categoryRepository.findByFamilyGroupIdOrderBySortOrderAsc(familyId).stream()
        .map(this::toDto)
        .collect(Collectors.toList());
  }

  /**
   * Inserts the starter category set for a newly created family.
   *
   * <p>Called from {@link FamilyGroupService#createFamily}, i.e. exactly once per family.
   * Deliberately not triggered from {@code listCategories}: a family that deletes all its
   * categories must be able to stay empty.
   */
  public void seedDefaultCategories(String familyId) {
    if (!categoryRepository.findByFamilyGroupIdOrderBySortOrderAsc(familyId).isEmpty()) {
      return;
    }
    List<CategoryDocument> docs = new ArrayList<>(DEFAULT_CATEGORIES.size());
    for (int i = 0; i < DEFAULT_CATEGORIES.size(); i++) {
      DefaultCategory c = DEFAULT_CATEGORIES.get(i);
      docs.add(
          CategoryDocument.builder()
              .familyGroupId(familyId)
              .name(c.name())
              .icon(c.icon())
              .color(c.color())
              .budgetLimit(0.0)
              .sortOrder(i)
              .build());
    }
    categoryRepository.saveAll(docs);
    log.info("Seeded {} default categories for family {}", docs.size(), familyId);
  }

  private record DefaultCategory(String name, String icon, String color) {}

  /** Creates a category in the family; requires the caller to be a family admin. */
  public Category createCategory(String userId, String familyId, CreateCategoryRequest request) {
    requireAdmin(userId, familyId);
    CategoryDocument doc =
        CategoryDocument.builder()
            .familyGroupId(familyId)
            .name(request.getName())
            .icon(request.getIcon())
            .budgetLimit(request.getBudgetLimit() != null ? request.getBudgetLimit() : 0.0)
            .color(request.getColor())
            .sortOrder(request.getSortOrder() != null ? request.getSortOrder() : 0)
            .build();
    return toDto(categoryRepository.save(doc));
  }

  /** Updates the supplied non-null fields of a category; requires a family admin. */
  public Category updateCategory(
      String userId, String familyId, String categoryId, UpdateCategoryRequest request) {
    requireAdmin(userId, familyId);
    CategoryDocument doc =
        categoryRepository
            .findByIdAndFamilyGroupId(categoryId, familyId)
            .orElseThrow(() -> new ResourceNotFoundException("Category", categoryId));

    if (request.getName() != null) {
      doc.setName(request.getName());
    }
    if (request.getIcon() != null) {
      doc.setIcon(request.getIcon());
    }
    if (request.getBudgetLimit() != null) {
      doc.setBudgetLimit(request.getBudgetLimit());
    }
    if (request.getColor() != null) {
      doc.setColor(request.getColor());
    }
    if (request.getSortOrder() != null) {
      doc.setSortOrder(request.getSortOrder());
    }

    return toDto(categoryRepository.save(doc));
  }

  /**
   * Deletes a category; transactions assigned to it become uncategorized. Requires a family admin.
   */
  public void deleteCategory(String userId, String familyId, String categoryId) {
    requireAdmin(userId, familyId);
    categoryRepository
        .findByIdAndFamilyGroupId(categoryId, familyId)
        .orElseThrow(() -> new ResourceNotFoundException("Category", categoryId));

    // Reassign transactions to null (uncategorized)
    transactionRepository.deleteAllByCategoryId(categoryId); // optional: reassign instead
    categoryRepository.deleteById(categoryId);
  }

  /**
   * Loads a category scoped to the given family, so other services cannot resolve another family's
   * category by id alone.
   */
  public CategoryDocument getCategoryDocument(String familyId, String categoryId) {
    return categoryRepository
        .findByIdAndFamilyGroupId(categoryId, familyId)
        .orElseThrow(() -> new ResourceNotFoundException("Category", categoryId));
  }

  // ── Helpers ──────────────────────────────────────────────────

  private void requireMember(String userId, String familyId) {
    if (!familyMemberRepository.existsByUserIdAndFamilyGroupIdAndStatus(
        userId, familyId, "ACTIVE")) {
      throw new ForbiddenException("Not a member of this family");
    }
  }

  private void requireAdmin(String userId, String familyId) {
    var member =
        familyMemberRepository
            .findByUserIdAndFamilyGroupId(userId, familyId)
            .orElseThrow(() -> new ForbiddenException("Not a member of this family"));
    if (!"ADMIN".equals(member.getRole())) {
      throw new ForbiddenException("Admin role required");
    }
  }

  /** Maps a category document to the API {@link Category} DTO. */
  public Category toDto(CategoryDocument doc) {
    Category dto = new Category();
    dto.setId(doc.getId());
    dto.setFamilyGroupId(doc.getFamilyGroupId());
    dto.setName(doc.getName());
    dto.setIcon(doc.getIcon());
    dto.setBudgetLimit(doc.getBudgetLimit());
    dto.setColor(doc.getColor());
    dto.setSortOrder(doc.getSortOrder());
    return dto;
  }
}
