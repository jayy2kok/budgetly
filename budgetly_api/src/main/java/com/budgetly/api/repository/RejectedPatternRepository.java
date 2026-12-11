package com.budgetly.api.repository;

import com.budgetly.api.document.RejectedPatternDocument;
import java.util.Optional;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface RejectedPatternRepository
    extends MongoRepository<RejectedPatternDocument, String> {
  Optional<RejectedPatternDocument> findByPatternId(String patternId);
}
