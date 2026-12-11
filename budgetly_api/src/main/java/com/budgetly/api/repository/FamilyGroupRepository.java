package com.budgetly.api.repository;

import com.budgetly.api.document.FamilyGroupDocument;
import java.util.Optional;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

/** Persistence for family groups and their invite codes. */
@Repository
public interface FamilyGroupRepository extends MongoRepository<FamilyGroupDocument, String> {
  /** Finds the family that owns the given invite code. */
  Optional<FamilyGroupDocument> findByInviteCode(String inviteCode);
}
