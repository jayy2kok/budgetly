package com.budgetly.api.repository;

import com.budgetly.api.document.CategoryDocument;
import java.util.List;
import java.util.Optional;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

/** Persistence for a family group's spending categories. */
@Repository
public interface CategoryRepository extends MongoRepository<CategoryDocument, String> {
  /** Returns a family's categories in display order. */
  List<CategoryDocument> findByFamilyGroupIdOrderBySortOrderAsc(String familyGroupId);

  /** Finds a category only when it belongs to the given family. */
  Optional<CategoryDocument> findByIdAndFamilyGroupId(String id, String familyGroupId);

  /** Whether the family already has a category with this name. */
  boolean existsByFamilyGroupIdAndName(String familyGroupId, String name);

  /** Deletes every category owned by the family. */
  void deleteAllByFamilyGroupId(String familyGroupId);
}
