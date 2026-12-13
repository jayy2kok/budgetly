import 'package:budgetly_api_client/budgetly_api_client.dart' as sdk;
import '../budget_service.dart';
import 'api_client.dart';

/// Real API implementation of [BudgetService] backed by the OpenAPI-generated
/// [sdk.DashboardApi].
class RemoteBudgetService implements BudgetService {
  final sdk.DashboardApi _api = sdk.DashboardApi(
    ApiClient.instance.dio,
    sdk.standardSerializers,
  );

  @override
  Future<Map<String, dynamic>> getDashboardData(String familyGroupId) async {
    final dashboard = (await _api.getDashboard(fid: familyGroupId)).data!;
    return {
      'monthlyBudgetLimit': dashboard.monthlyBudgetLimit,
      'totalSpent': dashboard.totalSpent,
      'leftToSpend': dashboard.leftToSpend,
      'dailyAverage': dashboard.dailyAverage,
      'projectedSpend': dashboard.projectedSpend,
      'estimatedSavings': dashboard.estimatedSavings,
    };
  }

  @override
  Future<Map<String, dynamic>> getBudgetSummary(
    String familyGroupId,
    String? month,
  ) async {
    final summary = (await _api.getBudgetSummary(
      fid: familyGroupId,
      month: month,
    )).data!;
    return {
      'month': summary.month,
      'overallLimit': summary.overallLimit,
      'overallSpent': summary.overallSpent,
      'categoryBreakdowns': [
        for (final b
            in summary.categoryBreakdowns ??
                const <sdk.CategoryBudgetBreakdown>[])
          {
            // Reconstruct the OpenAPI Category wire shape (matches the domain
            // Category.fromJson keys) so budget summaries stay a self-contained
            // map, as callers of the prior raw passthrough expected.
            'category': b.category == null
                ? null
                : {
                    'id': b.category!.id,
                    'familyGroupId': b.category!.familyGroupId,
                    'name': b.category!.name,
                    'icon': b.category!.icon,
                    'budgetLimit': b.category!.budgetLimit,
                    'color': b.category!.color,
                    'sortOrder': b.category!.sortOrder,
                  },
            'budgetLimit': b.budgetLimit,
            'spent': b.spent,
            'isOverBudget': b.isOverBudget,
          },
      ],
    };
  }

  @override
  Future<void> updateBudgetLimit(String familyGroupId, double limit) async {
    await _api.updateBudget(
      fid: familyGroupId,
      updateBudgetRequest: sdk.UpdateBudgetRequest(
        (b) => b.monthlyBudgetLimit = limit,
      ),
    );
  }
}
