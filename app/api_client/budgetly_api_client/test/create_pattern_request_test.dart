import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';

// tests for CreatePatternRequest
void main() {
  final instance = CreatePatternRequestBuilder();
  // TODO add properties to the builder and call build()

  group(CreatePatternRequest, () {
    // SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\")
    // String sender
    test('to test the property `sender`', () async {
      // TODO
    });

    // Anchor template with {tokens} that extracts the tagged spans
    // String template
    test('to test the property `template`', () async {
      // TODO
    });

    // ExtractionMap extractionMap
    test('to test the property `extractionMap`', () async {
      // TODO
    });

    // Fixed literal values per field (merchant, accountLast4, bankName, notes). A fixed value wins over the tagged/extracted value.
    // BuiltMap<String, String> fixedValues
    test('to test the property `fixedValues`', () async {
      // TODO
    });

    // The raw SMS the template was authored against
    // String sampleMessage
    test('to test the property `sampleMessage`', () async {
      // TODO
    });

    // Optional category override for transactions parsed by this template
    // String categoryName
    test('to test the property `categoryName`', () async {
      // TODO
    });

  });
}
