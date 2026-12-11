package com.budgetly.api;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/** Spring Boot entry point that boots the Budgetly API. */
@SpringBootApplication
public class BudgetlyApplication {
  /** Starts the Spring application context. */
  public static void main(String[] args) {
    SpringApplication.run(BudgetlyApplication.class, args);
  }
}
