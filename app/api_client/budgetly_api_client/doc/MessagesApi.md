# budgetly_api_client.api.MessagesApi

## Load the API package
```dart
import 'package:budgetly_api_client/api.dart';
```

All URIs are relative to *http://localhost:8080/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**bulkInsertMessages**](MessagesApi.md#bulkinsertmessages) | **POST** /messages/bulk | Bulk insert SMS messages for asynchronous processing


# **bulkInsertMessages**
> BulkMessageResponse bulkInsertMessages(bulkMessageRequest)

Bulk insert SMS messages for asynchronous processing

Bulk inserts incoming messages with PENDING status to be processed asynchronously by the change stream consumer.

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getMessagesApi();
final BulkMessageRequest bulkMessageRequest = ; // BulkMessageRequest | 

try {
    final response = api.bulkInsertMessages(bulkMessageRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling MessagesApi->bulkInsertMessages: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bulkMessageRequest** | [**BulkMessageRequest**](BulkMessageRequest.md)|  | 

### Return type

[**BulkMessageResponse**](BulkMessageResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

