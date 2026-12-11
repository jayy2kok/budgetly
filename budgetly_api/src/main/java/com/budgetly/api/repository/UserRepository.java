package com.budgetly.api.repository;

import com.budgetly.api.document.UserDocument;
import java.util.Optional;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

/** Persistence for application users, keyed by Google account and email. */
@Repository
public interface UserRepository extends MongoRepository<UserDocument, String> {
  /** Finds a user by their Google account id. */
  Optional<UserDocument> findByGoogleId(String googleId);

  /** Finds a user by email address. */
  Optional<UserDocument> findByEmail(String email);
}
