import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';

// tests for UpdatePatternRequest
void main() {
  final instance = UpdatePatternRequestBuilder();
  // TODO add properties to the builder and call build()

  group(UpdatePatternRequest, () {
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

    // Fixed literal values per field (merchant, accountLast4, bankName, notes). Omitted or empty leaves the stored values unchanged; JSON null clears them; a non-empty object replaces them.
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
