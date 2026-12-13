# budgetly_api_client.model.Transaction

## Load the model package
```dart
import 'package:budgetly_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**familyGroupId** | **String** |  | [optional] 
**createdByUserId** | **String** |  | [optional] 
**createdByUser** | [**User**](User.md) |  | [optional] 
**categoryId** | **String** |  | [optional] 
**category** | [**Category**](Category.md) |  | [optional] 
**amount** | **double** |  | [optional] 
**currency** | **String** |  | [optional] [default to 'INR']
**merchant** | **String** |  | [optional] 
**description** | **String** |  | [optional] 
**type** | [**TransactionType**](TransactionType.md) |  | [optional] 
**sourceType** | [**SourceType**](SourceType.md) |  | [optional] 
**sourceRawText** | **String** |  | [optional] 
**matchedPatternId** | **String** | ID of the regex pattern that parsed this transaction (if sourceType is REGEX_LOCAL) | [optional] 
**accountLast4** | **String** | Last 4 digits of the account/card the transaction was made from | [optional] 
**bankName** | **String** | Bank the account belongs to (e.g. HDFC Bank) | [optional] 
**notes** | **String** |  | [optional] 
**transactionDate** | [**DateTime**](DateTime.md) |  | [optional] 
**createdAt** | [**DateTime**](DateTime.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


