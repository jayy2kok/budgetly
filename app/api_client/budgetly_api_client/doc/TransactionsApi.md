# budgetly_api_client.api.TransactionsApi

## Load the API package
```dart
import 'package:budgetly_api_client/api.dart';
```

All URIs are relative to *http://localhost:8080/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createTransaction**](TransactionsApi.md#createtransaction) | **POST** /families/{fid}/transactions | Create a transaction
[**deleteTransaction**](TransactionsApi.md#deletetransaction) | **DELETE** /families/{fid}/transactions/{id} | Delete transaction
[**getTransaction**](TransactionsApi.md#gettransaction) | **GET** /families/{fid}/transactions/{id} | Get transaction detail
[**listTransactions**](TransactionsApi.md#listtransactions) | **GET** /families/{fid}/transactions | List transactions (paginated, filterable)
[**updateTransaction**](TransactionsApi.md#updatetransaction) | **PUT** /families/{fid}/transactions/{id} | Update transaction


# **createTransaction**
> Transaction createTransaction(fid, createTransactionRequest)

Create a transaction

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getTransactionsApi();
final String fid = fid_example; // String | Family group ID
final CreateTransactionRequest createTransactionRequest = ; // CreateTransactionRequest | 

try {
    final response = api.createTransaction(fid, createTransactionRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TransactionsApi->createTransaction: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **String**| Family group ID | 
 **createTransactionRequest** | [**CreateTransactionRequest**](CreateTransactionRequest.md)|  | 

### Return type

[**Transaction**](Transaction.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteTransaction**
> deleteTransaction(fid, id)

Delete transaction

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getTransactionsApi();
final String fid = fid_example; // String | Family group ID
final String id = id_example; // String | 

try {
    api.deleteTransaction(fid, id);
} on DioException catch (e) {
    print('Exception when calling TransactionsApi->deleteTransaction: $e\n');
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

# **getTransaction**
> Transaction getTransaction(fid, id)

Get transaction detail

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getTransactionsApi();
final String fid = fid_example; // String | Family group ID
final String id = id_example; // String | 

try {
    final response = api.getTransaction(fid, id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TransactionsApi->getTransaction: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **String**| Family group ID | 
 **id** | **String**|  | 

### Return type

[**Transaction**](Transaction.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listTransactions**
> TransactionPage listTransactions(fid, type, startDate, endDate, categoryId, createdByUserId, page, size, sort)

List transactions (paginated, filterable)

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getTransactionsApi();
final String fid = fid_example; // String | Family group ID
final TransactionType type = ; // TransactionType | 
final Date startDate = 2013-10-20; // Date | 
final Date endDate = 2013-10-20; // Date | 
final String categoryId = categoryId_example; // String | 
final String createdByUserId = createdByUserId_example; // String | 
final int page = 56; // int | 
final int size = 56; // int | 
final String sort = sort_example; // String | 

try {
    final response = api.listTransactions(fid, type, startDate, endDate, categoryId, createdByUserId, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TransactionsApi->listTransactions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **String**| Family group ID | 
 **type** | [**TransactionType**](.md)|  | [optional] 
 **startDate** | **Date**|  | [optional] 
 **endDate** | **Date**|  | [optional] 
 **categoryId** | **String**|  | [optional] 
 **createdByUserId** | **String**|  | [optional] 
 **page** | **int**|  | [optional] [default to 0]
 **size** | **int**|  | [optional] [default to 20]
 **sort** | **String**|  | [optional] [default to 'transactionDate,desc']

### Return type

[**TransactionPage**](TransactionPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateTransaction**
> Transaction updateTransaction(fid, id, updateTransactionRequest)

Update transaction

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getTransactionsApi();
final String fid = fid_example; // String | Family group ID
final String id = id_example; // String | 
final UpdateTransactionRequest updateTransactionRequest = ; // UpdateTransactionRequest | 

try {
    final response = api.updateTransaction(fid, id, updateTransactionRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TransactionsApi->updateTransaction: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **String**| Family group ID | 
 **id** | **String**|  | 
 **updateTransactionRequest** | [**UpdateTransactionRequest**](UpdateTransactionRequest.md)|  | 

### Return type

[**Transaction**](Transaction.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

