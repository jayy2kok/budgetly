package com.budgetly.api.repository;

import com.budgetly.api.document.TransactionDocument;
import java.time.Instant;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.data.mongodb.repository.Query;
import org.springframework.stereotype.Repository;

/** Persistence for the transactions owned by family groups. */
@Repository
public interface TransactionRepository extends MongoRepository<TransactionDocument, String> {

  /** Finds a transaction only when it belongs to the given family. */
  Optional<TransactionDocument> findByIdAndFamilyGroupId(String id, String familyGroupId);

  /** Returns a page of the family's transactions. */
  Page<TransactionDocument> findByFamilyGroupId(String familyGroupId, Pageable pageable);

  /** Returns a page of the family's transactions of one type. */
  @Query("{ 'familyGroupId': ?0, 'type': ?1 }")
  Page<TransactionDocument> findByFamilyGroupIdAndType(
      String familyGroupId, String type, Pageable pageable);

  /** Returns a page of the family's transactions within the date range. */
  @Query("{ 'familyGroupId': ?0, 'transactionDate': { '$gte': ?1, '$lte': ?2 } }")
  Page<TransactionDocument> findByFamilyGroupIdAndDateRange(
      String familyGroupId, Instant startDate, Instant endDate, Pageable pageable);

  /** Returns all of the family's transactions within the date range. */
  @Query("{ 'familyGroupId': ?0, 'transactionDate': { '$gte': ?1, '$lte': ?2 } }")
  List<TransactionDocument> findByFamilyGroupIdAndDateRangeList(
      String familyGroupId, Instant startDate, Instant endDate);

  /** Returns a page of the family's transactions in one category. */
  @Query("{ 'familyGroupId': ?0, 'categoryId': ?1 }")
  Page<TransactionDocument> findByFamilyGroupIdAndCategoryId(
      String familyGroupId, String categoryId, Pageable pageable);

  /** Returns the family's five most recent transactions. */
  List<TransactionDocument> findTop5ByFamilyGroupIdOrderByTransactionDateDesc(String familyGroupId);

  /** Deletes every transaction in the category. */
  void deleteAllByCategoryId(String categoryId);

  /** Deletes every transaction of the family. */
  void deleteAllByFamilyGroupId(String familyGroupId);
}
