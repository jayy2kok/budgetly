import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';


/// tests for PatternRegistryApi
void main() {
  final instance = BudgetlyApiClient().getPatternRegistryApi();

  group(PatternRegistryApi, () {
    // Author a new family-scoped pattern
    //
    // Creates a FAMILY-scoped pattern owned by the caller's family. The template is validated against the sample message and must extract an amount. A duplicate active FAMILY template for the same sender returns 409; an identical GLOBAL pattern does not block creation. 
    //
    //Future<SmsPattern> createPattern(CreatePatternRequest createPatternRequest) async
    test('test createPattern', () async {
      // TODO
    });

    // Disable a pattern for the caller's family
    //
    // A FAMILY-scoped pattern is deactivated (author or family admin only). A GLOBAL pattern is hidden for the caller's family only; other families keep matching it. Idempotent. 
    //
    //Future<SmsPattern> disablePattern(String id) async
    test('test disablePattern', () async {
      // TODO
    });

    // Re-enable a pattern for the caller's family
    //
    // A FAMILY-scoped pattern is reactivated (author or family admin only); returns 409 if another active pattern with the same template exists for the sender. A GLOBAL pattern is un-hidden for the caller's family. Idempotent. 
    //
    //Future<SmsPattern> enablePattern(String id) async
    test('test enablePattern', () async {
      // TODO
    });

    // Get list of known senders with pattern counts
    //
    //Future<BuiltList<GetPatternSenders200ResponseInner>> getPatternSenders() async
    test('test getPatternSenders', () async {
      // TODO
    });

    // Pattern library statistics
    //
    //Future<PatternStatsResponse> getPatternStats() async
    test('test getPatternStats', () async {
      // TODO
    });

    // Get patterns visible to the caller's family
    //
    // Returns active GLOBAL patterns plus every pattern owned by the caller's family (active and inactive). A global hidden by the caller's family is returned with `hiddenForFamily=true`; a disabled family pattern is returned with `active=false`. Supports delta sync via `since` on `updatedAt`; the Flutter client always performs a full refresh. 
    //
    //Future<BuiltList<SmsPattern>> getPatterns({ DateTime since }) async
    test('test getPatterns', () async {
      // TODO
    });

    // Promote a family pattern to the global registry
    //
    // Family admin only. The pattern must have reached the minimum usage threshold (`pattern.promote-usage-threshold`, default 3) before it can be promoted to the global library. 
    //
    //Future<SmsPattern> promotePattern(String id) async
    test('test promotePattern', () async {
      // TODO
    });

    // Report an incorrect pattern
    //
    // Flags a pattern as incorrect. If report count exceeds threshold, the pattern is auto-removed from the registry and moved to rejected_patterns. 
    //
    //Future<ReportPattern200Response> reportPattern(String id, PatternReportRequest patternReportRequest) async
    test('test reportPattern', () async {
      // TODO
    });

    // Update a pattern (editing a global customises it for the caller's family)
    //
    // A FAMILY-scoped pattern is edited in place by its author or a family admin. Editing a GLOBAL pattern never mutates the shared pattern: the caller's family gets a family-scoped copy carrying the new values, and the global is hidden for that family. The response is the pattern the family will now match (the copy for a global edit). 
    //
    //Future<SmsPattern> updatePattern(String id, UpdatePatternRequest updatePatternRequest) async
    test('test updatePattern', () async {
      // TODO
    });

    // Override the category for a pattern
    //
    // Sets a user-overridden category name for transactions parsed by this template. A blank or null name clears the override. FAMILY patterns require the caller to be the author or a family admin; GLOBAL patterns may be categorised by any caller (per family, without mutating the shared pattern). 
    //
    //Future<SmsPattern> updatePatternCategory(String id, UpdatePatternCategoryRequest updatePatternCategoryRequest) async
    test('test updatePatternCategory', () async {
      // TODO
    });

  });
}
