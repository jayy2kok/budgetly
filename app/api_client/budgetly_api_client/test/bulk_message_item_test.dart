import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';

// tests for BulkMessageItem
void main() {
  final instance = BulkMessageItemBuilder();
  // TODO add properties to the builder and call build()

  group(BulkMessageItem, () {
    // SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\")
    // String sender
    test('to test the property `sender`', () async {
      // TODO
    });

    // Full raw SMS text
    // String rawText
    test('to test the property `rawText`', () async {
      // TODO
    });

    // Actual SMS received timestamp (with offset). Falls back to server receipt time if omitted.
    // DateTime receivedAt
    test('to test the property `receivedAt`', () async {
      // TODO
    });

  });
}
