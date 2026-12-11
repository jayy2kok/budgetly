package com.budgetly.api.repository;

import com.budgetly.api.document.DeviceTokenDocument;
import java.util.Collection;
import java.util.List;
import java.util.Optional;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

/** Persistence for users' push-notification device registrations. */
@Repository
public interface DeviceTokenRepository extends MongoRepository<DeviceTokenDocument, String> {

  /** Looks up a device registration by its push token. */
  Optional<DeviceTokenDocument> findByToken(String token);

  /** Returns the devices registered to any of the given users. */
  List<DeviceTokenDocument> findByUserIdIn(Collection<String> userIds);

  /** Returns the devices registered to one user. */
  List<DeviceTokenDocument> findByUserId(String userId);
}
