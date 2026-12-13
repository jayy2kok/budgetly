import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';


/// tests for CategoriesApi
void main() {
  final instance = BudgetlyApiClient().getCategoriesApi();

  group(CategoriesApi, () {
    // Create a category (Admin only)
    //
    //Future<Category> createCategory(String fid, CreateCategoryRequest createCategoryRequest) async
    test('test createCategory', () async {
      // TODO
    });

    // Delete category (Admin only)
    //
    // Deleting a category will reassign all associated transactions to \"Uncategorized\".
    //
    //Future deleteCategory(String fid, String id) async
    test('test deleteCategory', () async {
      // TODO
    });

    // List all categories for a family
    //
    //Future<BuiltList<Category>> listCategories(String fid) async
    test('test listCategories', () async {
      // TODO
    });

    // Update category (name, icon, budget) (Admin only)
    //
    //Future<Category> updateCategory(String fid, String id, UpdateCategoryRequest updateCategoryRequest) async
    test('test updateCategory', () async {
      // TODO
    });

  });
}
