package com.budgetly.api.util;

import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;

/** UTC date helpers for month boundaries and the current year-month key. */
public class DateUtils {

  private DateUtils() {}

  /** Returns the first instant of the given {@code YYYY-MM} month, in UTC. */
  public static Instant startOfMonth(String yearMonth) {
    // yearMonth = "YYYY-MM"
    return LocalDate.parse(yearMonth + "-01", DateTimeFormatter.ISO_LOCAL_DATE)
        .atStartOfDay(ZoneOffset.UTC)
        .toInstant();
  }

  /** Returns the last instant of the given {@code YYYY-MM} month, in UTC. */
  public static Instant endOfMonth(String yearMonth) {
    LocalDate start = LocalDate.parse(yearMonth + "-01");
    LocalDate end = start.withDayOfMonth(start.lengthOfMonth());
    return end.atTime(23, 59, 59).toInstant(ZoneOffset.UTC);
  }

  /** Returns the current UTC year and month as {@code YYYY-MM}. */
  public static String currentYearMonth() {
    return LocalDate.now(ZoneOffset.UTC).format(DateTimeFormatter.ofPattern("yyyy-MM"));
  }
}
