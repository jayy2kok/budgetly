# budgetly_api_client.api.FamilyGroupsApi

## Load the API package
```dart
import 'package:budgetly_api_client/api.dart';
```

All URIs are relative to *http://localhost:8080/api/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createFamily**](FamilyGroupsApi.md#createfamily) | **POST** /families | Create a new family group
[**deleteFamily**](FamilyGroupsApi.md#deletefamily) | **DELETE** /families/{id} | Delete or leave family group
[**getFamily**](FamilyGroupsApi.md#getfamily) | **GET** /families/{id} | Get family group details
[**getMyFamily**](FamilyGroupsApi.md#getmyfamily) | **GET** /families/my | Get the active family group for the authenticated user, or auto-create one if none exists.
[**inviteToFamily**](FamilyGroupsApi.md#invitetofamily) | **POST** /families/{id}/invite | Generate invite link or send email invite (Admin only)
[**joinFamily**](FamilyGroupsApi.md#joinfamily) | **POST** /families/{id}/join | Join family via invite code
[**joinFamilyByCode**](FamilyGroupsApi.md#joinfamilybycode) | **POST** /families/join | Join family using only an invite code
[**listFamilyMembers**](FamilyGroupsApi.md#listfamilymembers) | **GET** /families/{id}/members | List family members
[**removeMember**](FamilyGroupsApi.md#removemember) | **DELETE** /families/{id}/members/{memberId} | Remove member from family
[**updateFamily**](FamilyGroupsApi.md#updatefamily) | **PUT** /families/{id} | Update family settings (currency, alerts, name) - Admin only
[**updateMember**](FamilyGroupsApi.md#updatemember) | **PUT** /families/{id}/members/{memberId} | Update member role/permissions


# **createFamily**
> FamilyGroup createFamily(createFamilyRequest)

Create a new family group

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getFamilyGroupsApi();
final CreateFamilyRequest createFamilyRequest = ; // CreateFamilyRequest | 

try {
    final response = api.createFamily(createFamilyRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling FamilyGroupsApi->createFamily: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createFamilyRequest** | [**CreateFamilyRequest**](CreateFamilyRequest.md)|  | 

### Return type

[**FamilyGroup**](FamilyGroup.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteFamily**
> deleteFamily(id)

Delete or leave family group

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getFamilyGroupsApi();
final String id = id_example; // String | Family group ID

try {
    api.deleteFamily(id);
} on DioException catch (e) {
    print('Exception when calling FamilyGroupsApi->deleteFamily: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Family group ID | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getFamily**
> FamilyGroup getFamily(id)

Get family group details

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getFamilyGroupsApi();
final String id = id_example; // String | Family group ID

try {
    final response = api.getFamily(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling FamilyGroupsApi->getFamily: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Family group ID | 

### Return type

[**FamilyGroup**](FamilyGroup.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getMyFamily**
> FamilyGroup getMyFamily()

Get the active family group for the authenticated user, or auto-create one if none exists.

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getFamilyGroupsApi();

try {
    final response = api.getMyFamily();
    print(response);
} on DioException catch (e) {
    print('Exception when calling FamilyGroupsApi->getMyFamily: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**FamilyGroup**](FamilyGroup.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **inviteToFamily**
> InviteResponse inviteToFamily(id, inviteRequest)

Generate invite link or send email invite (Admin only)

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getFamilyGroupsApi();
final String id = id_example; // String | Family group ID
final InviteRequest inviteRequest = ; // InviteRequest | 

try {
    final response = api.inviteToFamily(id, inviteRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling FamilyGroupsApi->inviteToFamily: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Family group ID | 
 **inviteRequest** | [**InviteRequest**](InviteRequest.md)|  | 

### Return type

[**InviteResponse**](InviteResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **joinFamily**
> FamilyMember joinFamily(id, joinFamilyRequest)

Join family via invite code

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getFamilyGroupsApi();
final String id = id_example; // String | Family group ID
final JoinFamilyRequest joinFamilyRequest = ; // JoinFamilyRequest | 

try {
    final response = api.joinFamily(id, joinFamilyRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling FamilyGroupsApi->joinFamily: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Family group ID | 
 **joinFamilyRequest** | [**JoinFamilyRequest**](JoinFamilyRequest.md)|  | 

### Return type

[**FamilyMember**](FamilyMember.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **joinFamilyByCode**
> FamilyMember joinFamilyByCode(joinFamilyRequest)

Join family using only an invite code

Resolves the family from the invite code itself, so clients that only have a code (QR scan, deep link) do not need to know the family id up front. 

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getFamilyGroupsApi();
final JoinFamilyRequest joinFamilyRequest = ; // JoinFamilyRequest | 

try {
    final response = api.joinFamilyByCode(joinFamilyRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling FamilyGroupsApi->joinFamilyByCode: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **joinFamilyRequest** | [**JoinFamilyRequest**](JoinFamilyRequest.md)|  | 

### Return type

[**FamilyMember**](FamilyMember.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listFamilyMembers**
> BuiltList<FamilyMember> listFamilyMembers(id)

List family members

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getFamilyGroupsApi();
final String id = id_example; // String | Family group ID

try {
    final response = api.listFamilyMembers(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling FamilyGroupsApi->listFamilyMembers: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Family group ID | 

### Return type

[**BuiltList&lt;FamilyMember&gt;**](FamilyMember.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **removeMember**
> removeMember(id, memberId)

Remove member from family

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getFamilyGroupsApi();
final String id = id_example; // String | Family group ID
final String memberId = memberId_example; // String | 

try {
    api.removeMember(id, memberId);
} on DioException catch (e) {
    print('Exception when calling FamilyGroupsApi->removeMember: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Family group ID | 
 **memberId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateFamily**
> FamilyGroup updateFamily(id, updateFamilyRequest)

Update family settings (currency, alerts, name) - Admin only

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getFamilyGroupsApi();
final String id = id_example; // String | Family group ID
final UpdateFamilyRequest updateFamilyRequest = ; // UpdateFamilyRequest | 

try {
    final response = api.updateFamily(id, updateFamilyRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling FamilyGroupsApi->updateFamily: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Family group ID | 
 **updateFamilyRequest** | [**UpdateFamilyRequest**](UpdateFamilyRequest.md)|  | 

### Return type

[**FamilyGroup**](FamilyGroup.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateMember**
> FamilyMember updateMember(id, memberId, updateMemberRequest)

Update member role/permissions

### Example
```dart
import 'package:budgetly_api_client/api.dart';

final api = BudgetlyApiClient().getFamilyGroupsApi();
final String id = id_example; // String | Family group ID
final String memberId = memberId_example; // String | 
final UpdateMemberRequest updateMemberRequest = ; // UpdateMemberRequest | 

try {
    final response = api.updateMember(id, memberId, updateMemberRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling FamilyGroupsApi->updateMember: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Family group ID | 
 **memberId** | **String**|  | 
 **updateMemberRequest** | [**UpdateMemberRequest**](UpdateMemberRequest.md)|  | 

### Return type

[**FamilyMember**](FamilyMember.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

