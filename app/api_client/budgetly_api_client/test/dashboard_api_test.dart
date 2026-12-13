import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';


/// tests for DashboardApi
void main() {
  final instance = BudgetlyApiClient().getDashboardApi();

  group(DashboardApi, () {
    // Monthly budget summary with per-category breakdowns
    //
    //Future<BudgetSummary> getBudgetSummary(String fid, { String month }) async
    test('test getBudgetSummary', () async {
      // TODO
    });

    // Aggregated dashboard data
    //
    //Future<DashboardData> getDashboard(String fid, { String month }) async
    test('test getDashboard', () async {
      // TODO
    });

    // Update overall monthly budget limit
    //
    //Future<FamilyGroup> updateBudget(String fid, UpdateBudgetRequest updateBudgetRequest) async
    test('test updateBudget', () async {
      // TODO
    });

  });
}
