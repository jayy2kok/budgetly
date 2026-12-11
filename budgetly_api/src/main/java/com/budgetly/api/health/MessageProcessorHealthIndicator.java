package com.budgetly.api.health;

import com.budgetly.api.listener.MessageChangeStreamListener;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.health.contributor.Health;
import org.springframework.boot.health.contributor.HealthIndicator;
import org.springframework.stereotype.Component;

/** Reports whether the message change-stream consumer is running as an actuator health detail. */
@Component
public class MessageProcessorHealthIndicator implements HealthIndicator {

  private final MessageChangeStreamListener listener;

  /** Creates the indicator, tolerating a missing listener when the stream is disabled. */
  public MessageProcessorHealthIndicator(
      @Autowired(required = false) MessageChangeStreamListener listener) {
    this.listener = listener;
  }

  @Override
  public Health health() {
    if (listener != null && listener.isRunning()) {
      return Health.up().withDetail("status", "Active").build();
    } else {
      return Health.up().withDetail("status", "Not Running/Disabled").build();
    }
  }
}
