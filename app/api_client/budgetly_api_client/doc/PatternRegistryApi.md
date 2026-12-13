# budgetly_api_client.api.PatternRegistryApi

## Load the API package
```dart
import 'package:budgetly_api_client/api.dart';
```

All URIs are relative to *http://localhost:8080/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createPattern**](PatternRegistryApi.md#createpattern) | **POST** /patterns | Author a new family-scoped pattern
[**disablePattern**](PatternRegistryApi.md#disablepattern) | **POST** /patterns/{id}/disable | Disable a pattern for the caller&#39;s family
[**enablePattern**](PatternRegistryApi.md#enablepattern) | **POST** /patterns/{id}/enable | Re-enable a pattern for the caller&#39;s family
[**getPatternSenders**](PatternRegistryApi.md#getpatternsenders) | **GET** /patterns/senders | Get list of known senders with pattern counts
[**getPatternStats**](PatternRegistryApi.md#getpatternstats) | **GET** /patterns/stats | Pattern library statistics
[**getPatterns**](PatternRegistryApi.md#getpatterns) | **GET** /patterns | Get patterns visible to the caller&#39;s family
[**promotePattern**](PatternRegistryApi.md#promotepattern) | **POST** /patterns/{id}/promote | Promote a family pattern to the global registry
[**reportPattern**](PatternRegistryApi.md#reportpattern) | **POST** /patterns/{id}/report | Report an incorrect pattern
[**updatePattern**](PatternRegistryApi.md#updatepattern) | **PUT** /patterns/{id} | Update a pattern (editing a global customises it for the caller&#39;s family)
[**updatePatternCategory**](PatternRegistryApi.md#updatepatterncategory) | **PATCH** /patterns/{id}/category | Override the category for a pattern


# **createPattern**
> SmsPattern createPattern(createPatternRequest)

Author a new family-scoped pattern

Creates a FAMILY-scoped pattern owned by the caller's family. The template is validated against the sample message and must extract an amount. A duplicate active FAMILY template for the same sender returns 409; an identical GLOBAL pattern does not block creation. 

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getPatternRegistryApi();
final CreatePatternRequest createPatternRequest = ; // CreatePatternRequest | 

try {
    final response = api.createPattern(createPatternRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PatternRegistryApi->createPattern: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createPatternRequest** | [**CreatePatternRequest**](CreatePatternRequest.md)|  | 

### Return type

[**SmsPattern**](SmsPattern.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **disablePattern**
> SmsPattern disablePattern(id)

Disable a pattern for the caller's family

A FAMILY-scoped pattern is deactivated (author or family admin only). A GLOBAL pattern is hidden for the caller's family only; other families keep matching it. Idempotent. 

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getPatternRegistryApi();
final String id = id_example; // String | 

try {
    final response = api.disablePattern(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PatternRegistryApi->disablePattern: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**SmsPattern**](SmsPattern.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **enablePattern**
> SmsPattern enablePattern(id)

Re-enable a pattern for the caller's family

A FAMILY-scoped pattern is reactivated (author or family admin only); returns 409 if another active pattern with the same template exists for the sender. A GLOBAL pattern is un-hidden for the caller's family. Idempotent. 

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getPatternRegistryApi();
final String id = id_example; // String | 

try {
    final response = api.enablePattern(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PatternRegistryApi->enablePattern: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**SmsPattern**](SmsPattern.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPatternSenders**
> BuiltList<GetPatternSenders200ResponseInner> getPatternSenders()

Get list of known senders with pattern counts

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getPatternRegistryApi();

try {
    final response = api.getPatternSenders();
    print(response);
} on DioException catch (e) {
    print('Exception when calling PatternRegistryApi->getPatternSenders: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;GetPatternSenders200ResponseInner&gt;**](GetPatternSenders200ResponseInner.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPatternStats**
> PatternStatsResponse getPatternStats()

Pattern library statistics

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getPatternRegistryApi();

try {
    final response = api.getPatternStats();
    print(response);
} on DioException catch (e) {
    print('Exception when calling PatternRegistryApi->getPatternStats: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**PatternStatsResponse**](PatternStatsResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPatterns**
> BuiltList<SmsPattern> getPatterns(since)

Get patterns visible to the caller's family

Returns active GLOBAL patterns plus every pattern owned by the caller's family (active and inactive). A global hidden by the caller's family is returned with `hiddenForFamily=true`; a disabled family pattern is returned with `active=false`. Supports delta sync via `since` on `updatedAt`; the Flutter client always performs a full refresh. 

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getPatternRegistryApi();
final DateTime since = 2013-10-20T19:20:30+01:00; // DateTime | ISO 8601 timestamp for delta sync (returns patterns created/updated after this time)

try {
    final response = api.getPatterns(since);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PatternRegistryApi->getPatterns: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **since** | **DateTime**| ISO 8601 timestamp for delta sync (returns patterns created/updated after this time) | [optional] 

### Return type

[**BuiltList&lt;SmsPattern&gt;**](SmsPattern.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **promotePattern**
> SmsPattern promotePattern(id)

Promote a family pattern to the global registry

Family admin only. The pattern must have reached the minimum usage threshold (`pattern.promote-usage-threshold`, default 3) before it can be promoted to the global library. 

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getPatternRegistryApi();
final String id = id_example; // String | 

try {
    final response = api.promotePattern(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PatternRegistryApi->promotePattern: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**SmsPattern**](SmsPattern.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reportPattern**
> ReportPattern200Response reportPattern(id, patternReportRequest)

Report an incorrect pattern

Flags a pattern as incorrect. If report count exceeds threshold, the pattern is auto-removed from the registry and moved to rejected_patterns. 

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getPatternRegistryApi();
final String id = id_example; // String | 
final PatternReportRequest patternReportRequest = ; // PatternReportRequest | 

try {
    final response = api.reportPattern(id, patternReportRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PatternRegistryApi->reportPattern: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **patternReportRequest** | [**PatternReportRequest**](PatternReportRequest.md)|  | 

### Return type

[**ReportPattern200Response**](ReportPattern200Response.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updatePattern**
> SmsPattern updatePattern(id, updatePatternRequest)

Update a pattern (editing a global customises it for the caller's family)

A FAMILY-scoped pattern is edited in place by its author or a family admin. Editing a GLOBAL pattern never mutates the shared pattern: the caller's family gets a family-scoped copy carrying the new values, and the global is hidden for that family. The response is the pattern the family will now match (the copy for a global edit). 

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getPatternRegistryApi();
final String id = id_example; // String | 
final UpdatePatternRequest updatePatternRequest = ; // UpdatePatternRequest | 

try {
    final response = api.updatePattern(id, updatePatternRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PatternRegistryApi->updatePattern: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **updatePatternRequest** | [**UpdatePatternRequest**](UpdatePatternRequest.md)|  | 

### Return type

[**SmsPattern**](SmsPattern.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updatePatternCategory**
> SmsPattern updatePatternCategory(id, updatePatternCategoryRequest)

Override the category for a pattern

Sets a user-overridden category name for transactions parsed by this template. A blank or null name clears the override. FAMILY patterns require the caller to be the author or a family admin; GLOBAL patterns may be categorised by any caller (per family, without mutating the shared pattern). 

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getPatternRegistryApi();
final String id = id_example; // String | 
final UpdatePatternCategoryRequest updatePatternCategoryRequest = ; // UpdatePatternCategoryRequest | 

try {
    final response = api.updatePatternCategory(id, updatePatternCategoryRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PatternRegistryApi->updatePatternCategory: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **updatePatternCategoryRequest** | [**UpdatePatternCategoryRequest**](UpdatePatternCategoryRequest.md)|  | 

### Return type

[**SmsPattern**](SmsPattern.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

