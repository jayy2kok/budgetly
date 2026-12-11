package com.budgetly.api.document;

import java.time.Instant;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;

/**
 * A persisted change-stream resume token, letting the message listener restart where it stopped.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Document(collection = "change_stream_tokens")
public class ChangeStreamTokenDocument {

  @Id private String id; // "message-processor"

  private String token; // base64 resume token

  @Builder.Default private Instant updatedAt = Instant.now();
}
