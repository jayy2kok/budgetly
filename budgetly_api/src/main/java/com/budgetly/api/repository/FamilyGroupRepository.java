package com.budgetly.api.repository;

import com.budgetly.api.document.FamilyGroupDocument;
import java.util.Optional;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface FamilyGroupRepository extends MongoRepository<FamilyGroupDocument, String> {
  Optional<FamilyGroupDocument> findByInviteCode(String inviteCode);
}
