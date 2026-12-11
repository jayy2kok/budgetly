package com.budgetly.api.repository;

import com.budgetly.api.document.ChangeStreamTokenDocument;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

/** Persistence for the change-stream resume tokens used to restart message processing. */
@Repository
public interface ChangeStreamTokenRepository
    extends MongoRepository<ChangeStreamTokenDocument, String> {}
