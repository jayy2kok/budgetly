# budgetly_api_client.api.CategoriesApi

## Load the API package
```dart
import 'package:budgetly_api_client/api.dart';
```

All URIs are relative to *http://localhost:8080/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createCategory**](CategoriesApi.md#createcategory) | **POST** /families/{fid}/categories | Create a category (Admin only)
[**deleteCategory**](CategoriesApi.md#deletecategory) | **DELETE** /families/{fid}/categories/{id} | Delete category (Admin only)
[**listCategories**](CategoriesApi.md#listcategories) | **GET** /families/{fid}/categories | List all categories for a family
[**updateCategory**](CategoriesApi.md#updatecategory) | **PUT** /families/{fid}/categories/{id} | Update category (name, icon, budget) (Admin only)


# **createCategory**
> Category createCategory(fid, createCategoryRequest)

Create a category (Admin only)

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getCategoriesApi();
final String fid = fid_example; // String | Family group ID
final CreateCategoryRequest createCategoryRequest = ; // CreateCategoryRequest | 

try {
    final response = api.createCategory(fid, createCategoryRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling CategoriesApi->createCategory: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **String**| Family group ID | 
 **createCategoryRequest** | [**CreateCategoryRequest**](CreateCategoryRequest.md)|  | 

### Return type

[**Category**](Category.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteCategory**
> deleteCategory(fid, id)

Delete category (Admin only)

Deleting a category will reassign all associated transactions to \"Uncategorized\".

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getCategoriesApi();
final String fid = fid_example; // String | Family group ID
final String id = id_example; // String | 

try {
    api.deleteCategory(fid, id);
} on DioException catch (e) {
    print('Exception when calling CategoriesApi->deleteCategory: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **String**| Family group ID | 
 **id** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listCategories**
> BuiltList<Category> listCategories(fid)

List all categories for a family

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getCategoriesApi();
final String fid = fid_example; // String | Family group ID

try {
    final response = api.listCategories(fid);
    print(response);
} on DioException catch (e) {
    print('Exception when calling CategoriesApi->listCategories: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **String**| Family group ID | 

### Return type

[**BuiltList&lt;Category&gt;**](Category.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateCategory**
> Category updateCategory(fid, id, updateCategoryRequest)

Update category (name, icon, budget) (Admin only)

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getCategoriesApi();
final String fid = fid_example; // String | Family group ID
final String id = id_example; // String | 
final UpdateCategoryRequest updateCategoryRequest = ; // UpdateCategoryRequest | 

try {
    final response = api.updateCategory(fid, id, updateCategoryRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling CategoriesApi->updateCategory: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **String**| Family group ID | 
 **id** | **String**|  | 
 **updateCategoryRequest** | [**UpdateCategoryRequest**](UpdateCategoryRequest.md)|  | 

### Return type

[**Category**](Category.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

