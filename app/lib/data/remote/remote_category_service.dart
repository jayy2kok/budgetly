import 'package:budgetly_api_client/budgetly_api_client.dart' as sdk;
import '../../models/category.dart';
import '../category_service.dart';
import 'api_client.dart';

/// Real API implementation of [CategoryService] backed by the OpenAPI-generated
/// [sdk.CategoriesApi].
class RemoteCategoryService implements CategoryService {
  final sdk.CategoriesApi _api =
      sdk.CategoriesApi(ApiClient.instance.dio, sdk.standardSerializers);

  @override
  Future<List<Category>> getCategories(String familyGroupId) async {
    final list = (await _api.listCategories(fid: familyGroupId)).data!;
    return list.map(_toDomainCategory).toList();
  }

  @override
  Future<Category> createCategory(
      String familyGroupId, Map<String, dynamic> data) async {
    final result = await _api.createCategory(
      fid: familyGroupId,
      createCategoryRequest: sdk.CreateCategoryRequest(
        (b) {
          b.name = data['name'] as String;
          b.icon = data['icon'] as String? ?? '';
          final budgetLimit = data['budgetLimit'];
          if (budgetLimit != null) b.budgetLimit = (budgetLimit as num).toDouble();
          final color = data['color'];
          if (color != null) b.color = color as String;
          final sortOrder = data['sortOrder'];
          if (sortOrder != null) b.sortOrder = sortOrder as int;
        },
      ),
    );
    return _toDomainCategory(result.data!);
  }

  @override
  Future<Category> updateCategory(
      String familyGroupId, String id, Map<String, dynamic> data) async {
    final result = await _api.updateCategory(
      fid: familyGroupId,
      id: id,
      updateCategoryRequest: sdk.UpdateCategoryRequest(
        (b) {
          final name = data['name'];
          if (name != null) b.name = name as String;
          final icon = data['icon'];
          if (icon != null) b.icon = icon as String;
          final budgetLimit = data['budgetLimit'];
          if (budgetLimit != null) {
            b.budgetLimit = (budgetLimit as num).toDouble();
          }
          final color = data['color'];
          if (color != null) b.color = color as String;
          final sortOrder = data['sortOrder'];
          if (sortOrder != null) b.sortOrder = sortOrder as int;
        },
      ),
    );
    return _toDomainCategory(result.data!);
  }

  @override
  Future<void> deleteCategory(String familyGroupId, String id) async {
    await _api.deleteCategory(fid: familyGroupId, id: id);
  }

  /// Maps the OpenAPI-generated [sdk.Category] onto the app's [Category] model.
  /// The generated fields are nullable, so fall back to the domain defaults for
  /// anything the backend may legally omit.
  Category _toDomainCategory(sdk.Category c) => Category(
        id: c.id!,
        familyGroupId: c.familyGroupId!,
        name: c.name!,
        icon: c.icon ?? '',
        budgetLimit: c.budgetLimit ?? 0,
        color: c.color ?? '#5B5EF4',
        sortOrder: c.sortOrder ?? 0,
      );
}