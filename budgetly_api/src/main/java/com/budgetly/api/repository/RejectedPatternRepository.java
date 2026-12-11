package com.budgetly.api.repository;

import com.budgetly.api.document.RejectedPatternDocument;
import java.util.Optional;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

/** Persistence for user reports of rejected patterns, used to retire bad patterns. */
@Repository
public interface RejectedPatternRepository
    extends MongoRepository<RejectedPatternDocument, String> {
  /** Finds the rejection record for a pattern. */
  Optional<RejectedPatternDocument> findByPatternId(String patternId);
}
