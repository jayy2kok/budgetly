package com.budgetly.api.repository;

import com.budgetly.api.document.HiddenPatternDocument;
import java.util.List;
import java.util.Optional;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

/** Persistence for the patterns a family has hidden from its registry view. */
@Repository
public interface HiddenPatternRepository extends MongoRepository<HiddenPatternDocument, String> {
  /** Returns the patterns hidden by the family. */
  List<HiddenPatternDocument> findByFamilyGroupId(String familyGroupId);

  /** Finds a family's hidden entry for one pattern. */
  Optional<HiddenPatternDocument> findByFamilyGroupIdAndPatternId(
      String familyGroupId, String patternId);

  /** Un-hides a pattern for the family. */
  void deleteByFamilyGroupIdAndPatternId(String familyGroupId, String patternId);
}
