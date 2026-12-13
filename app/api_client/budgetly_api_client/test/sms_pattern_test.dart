import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';

// tests for SmsPattern
void main() {
  final instance = SmsPatternBuilder();
  // TODO add properties to the builder and call build()

  group(SmsPattern, () {
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\", \"ICICIB\")
    // String sender
    test('to test the property `sender`', () async {
      // TODO
    });

    // Anchor template with {tokens}
    // String template
    test('to test the property `template`', () async {
      // TODO
    });

    // ExtractionMap extractionMap
    test('to test the property `extractionMap`', () async {
      // TODO
    });

    // Fixed literal values per field (merchant, accountLast4, bankName, notes). A fixed value wins over the tagged/extracted value; empty means use extraction.
    // BuiltMap<String, String> fixedValues
    test('to test the property `fixedValues`', () async {
      // TODO
    });

    // The original SMS that generated this pattern
    // String sampleMessage
    test('to test the property `sampleMessage`', () async {
      // TODO
    });

    // Global counter of successful matches across all users
    // int usageCount
    test('to test the property `usageCount`', () async {
      // TODO
    });

    // User-overridden category name for transactions parsed by this template (resolved per family)
    // String categoryName
    test('to test the property `categoryName`', () async {
      // TODO
    });

    // PatternScope scope
    test('to test the property `scope`', () async {
      // TODO
    });

    // Family that authored this pattern; null for global patterns
    // String ownerFamilyGroupId
    test('to test the property `ownerFamilyGroupId`', () async {
      // TODO
    });

    // User who authored this pattern; null for LLM-learned global patterns
    // String createdByUserId
    test('to test the property `createdByUserId`', () async {
      // TODO
    });

    // PatternSource source_
    test('to test the property `source_`', () async {
      // TODO
    });

    // Whether the pattern is active (in the registry)
    // bool active
    test('to test the property `active`', () async {
      // TODO
    });

    // True when the caller's family has hidden this GLOBAL pattern. Always false for FAMILY-scoped patterns (use `active` there). 
    // bool hiddenForFamily
    test('to test the property `hiddenForFamily`', () async {
      // TODO
    });

    // DateTime createdAt
    test('to test the property `createdAt`', () async {
      // TODO
    });

    // DateTime updatedAt
    test('to test the property `updatedAt`', () async {
      // TODO
    });

  });
}
