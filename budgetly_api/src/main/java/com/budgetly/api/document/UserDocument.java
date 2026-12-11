package com.budgetly.api.document;

import java.time.Instant;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;

/** An authenticated application user, keyed by their Google account and email. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Document(collection = "users")
public class UserDocument {

  @Id private String id;

  @Indexed(unique = true)
  private String googleId;

  private String displayName;

  @Indexed(unique = true)
  private String email;

  private String avatarUrl;

  @Builder.Default private Instant createdAt = Instant.now();
}
