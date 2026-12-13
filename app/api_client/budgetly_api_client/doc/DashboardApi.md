# budgetly_api_client.api.DashboardApi

## Load the API package
```dart
import 'package:budgetly_api_client/api.dart';
```

All URIs are relative to *http://localhost:8080/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getBudgetSummary**](DashboardApi.md#getbudgetsummary) | **GET** /families/{fid}/budget/summary | Monthly budget summary with per-category breakdowns
[**getDashboard**](DashboardApi.md#getdashboard) | **GET** /families/{fid}/dashboard | Aggregated dashboard data
[**updateBudget**](DashboardApi.md#updatebudget) | **PUT** /families/{fid}/budget | Update overall monthly budget limit


# **getBudgetSummary**
> BudgetSummary getBudgetSummary(fid, month)

Monthly budget summary with per-category breakdowns

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getDashboardApi();
final String fid = fid_example; // String | Family group ID
final String month = month_example; // String | 

try {
    final response = api.getBudgetSummary(fid, month);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DashboardApi->getBudgetSummary: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **String**| Family group ID | 
 **month** | **String**|  | [optional] 

### Return type

[**BudgetSummary**](BudgetSummary.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDashboard**
> DashboardData getDashboard(fid, month)

Aggregated dashboard data

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getDashboardApi();
final String fid = fid_example; // String | Family group ID
final String month = month_example; // String | Month in YYYY-MM format (defaults to current month)

try {
    final response = api.getDashboard(fid, month);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DashboardApi->getDashboard: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **String**| Family group ID | 
 **month** | **String**| Month in YYYY-MM format (defaults to current month) | [optional] 

### Return type

[**DashboardData**](DashboardData.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateBudget**
> FamilyGroup updateBudget(fid, updateBudgetRequest)

Update overall monthly budget limit

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getDashboardApi();
final String fid = fid_example; // String | Family group ID
final UpdateBudgetRequest updateBudgetRequest = ; // UpdateBudgetRequest | 

try {
    final response = api.updateBudget(fid, updateBudgetRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DashboardApi->updateBudget: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **String**| Family group ID | 
 **updateBudgetRequest** | [**UpdateBudgetRequest**](UpdateBudgetRequest.md)|  | 

### Return type

[**FamilyGroup**](FamilyGroup.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

