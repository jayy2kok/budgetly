import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';

// tests for Transaction
void main() {
  final instance = TransactionBuilder();
  // TODO add properties to the builder and call build()

  group(Transaction, () {
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // String familyGroupId
    test('to test the property `familyGroupId`', () async {
      // TODO
    });

    // String createdByUserId
    test('to test the property `createdByUserId`', () async {
      // TODO
    });

    // User createdByUser
    test('to test the property `createdByUser`', () async {
      // TODO
    });

    // String categoryId
    test('to test the property `categoryId`', () async {
      // TODO
    });

    // Category category
    test('to test the property `category`', () async {
      // TODO
    });

    // double amount
    test('to test the property `amount`', () async {
      // TODO
    });

    // String currency (default value: 'INR')
    test('to test the property `currency`', () async {
      // TODO
    });

    // String merchant
    test('to test the property `merchant`', () async {
      // TODO
    });

    // String description
    test('to test the property `description`', () async {
      // TODO
    });

    // TransactionType type
    test('to test the property `type`', () async {
      // TODO
    });

    // SourceType sourceType
    test('to test the property `sourceType`', () async {
      // TODO
    });

    // String sourceRawText
    test('to test the property `sourceRawText`', () async {
      // TODO
    });

    // ID of the regex pattern that parsed this transaction (if sourceType is REGEX_LOCAL)
    // String matchedPatternId
    test('to test the property `matchedPatternId`', () async {
      // TODO
    });

    // Last 4 digits of the account/card the transaction was made from
    // String accountLast4
    test('to test the property `accountLast4`', () async {
      // TODO
    });

    // Bank the account belongs to (e.g. HDFC Bank)
    // String bankName
    test('to test the property `bankName`', () async {
      // TODO
    });

    // String notes
    test('to test the property `notes`', () async {
      // TODO
    });

    // DateTime transactionDate
    test('to test the property `transactionDate`', () async {
      // TODO
    });

    // DateTime createdAt
    test('to test the property `createdAt`', () async {
      // TODO
    });

  });
}
