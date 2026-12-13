# budgetly_api_client.api.AuthApi

## Load the API package
```dart
import 'package:budgetly_api_client/api.dart';
```

All URIs are relative to *http://localhost:8080/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getCurrentUser**](AuthApi.md#getcurrentuser) | **GET** /auth/me | Get current user profile
[**googleSignIn**](AuthApi.md#googlesignin) | **POST** /auth/google | Exchange Google ID token for app JWT
[**refreshToken**](AuthApi.md#refreshtoken) | **POST** /auth/refresh | Refresh JWT token


# **getCurrentUser**
> User getCurrentUser()

Get current user profile

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getAuthApi();

try {
    final response = api.getCurrentUser();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthApi->getCurrentUser: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**User**](User.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **googleSignIn**
> AuthResponse googleSignIn(googleSignInRequest)

Exchange Google ID token for app JWT

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getAuthApi();
final GoogleSignInRequest googleSignInRequest = ; // GoogleSignInRequest | 

try {
    final response = api.googleSignIn(googleSignInRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthApi->googleSignIn: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **googleSignInRequest** | [**GoogleSignInRequest**](GoogleSignInRequest.md)|  | 

### Return type

[**AuthResponse**](AuthResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **refreshToken**
> AuthResponse refreshToken(refreshTokenRequest)

Refresh JWT token

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getAuthApi();
final RefreshTokenRequest refreshTokenRequest = ; // RefreshTokenRequest | 

try {
    final response = api.refreshToken(refreshTokenRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthApi->refreshToken: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **refreshTokenRequest** | [**RefreshTokenRequest**](RefreshTokenRequest.md)|  | 

### Return type

[**AuthResponse**](AuthResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

