# budgetly_api_client.api.DevicesApi

## Load the API package
```dart
import 'package:budgetly_api_client/api.dart';
```

All URIs are relative to *http://localhost:8080/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**registerDevice**](DevicesApi.md#registerdevice) | **POST** /devices | Register (or refresh) a push-notification token for the caller
[**unregisterDevice**](DevicesApi.md#unregisterdevice) | **DELETE** /devices/{token} | Remove a push token (call on sign-out)


# **registerDevice**
> registerDevice(registerDeviceRequest)

Register (or refresh) a push-notification token for the caller

Upserts a device token against the authenticated user. Registering the same token again refreshes its platform and last-seen time, so clients may call this on every sign-in without creating duplicates. 

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getDevicesApi();
final RegisterDeviceRequest registerDeviceRequest = ; // RegisterDeviceRequest | 

try {
    api.registerDevice(registerDeviceRequest);
} on DioException catch (e) {
    print('Exception when calling DevicesApi->registerDevice: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **registerDeviceRequest** | [**RegisterDeviceRequest**](RegisterDeviceRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **unregisterDevice**
> unregisterDevice(token)

Remove a push token (call on sign-out)

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getDevicesApi();
final String token = token_example; // String | Push token to remove

try {
    api.unregisterDevice(token);
} on DioException catch (e) {
    print('Exception when calling DevicesApi->unregisterDevice: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **token** | **String**| Push token to remove | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

