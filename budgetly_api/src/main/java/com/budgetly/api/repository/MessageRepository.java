package com.budgetly.api.repository;

import com.budgetly.api.document.MessageDocument;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

/** Persistence for ingested SMS messages and their processing state. */
@Repository
public interface MessageRepository extends MongoRepository<MessageDocument, String> {
  /** Deletes every message ingested for the family. */
  void deleteAllByFamilyGroupId(String familyGroupId);
}
