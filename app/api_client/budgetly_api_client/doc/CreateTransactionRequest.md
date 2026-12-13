# budgetly_api_client.model.CreateTransactionRequest

## Load the model package
```dart
import 'package:budgetly_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**amount** | **double** |  | 
**currency** | **String** |  | [optional] [default to 'INRF']
**merchant** | **String** |  | 
**description** | **String** |  | [optional] 
**type** | [**TransactionType**](TransactionType.md) |  | 
**categoryId** | **String** |  | [optional] 
**sourceType** | [**SourceType**](SourceType.md) |  | [optional] 
**sourceRawText** | **String** |  | [optional] 
**matchedPatternId** | **String** |  | [optional] 
**familyGroupId** | **String** |  | [optional] 
**splitMethod** | [**SplitMethod**](SplitMethod.md) |  | [optional] 
**splitConfig** | **BuiltMap&lt;String, num&gt;** |  | [optional] 
**accountLast4** | **String** | Last 4 digits of the account/card the transaction was made from | [optional] 
**bankName** | **String** | Bank the account belongs to (e.g. HDFC Bank) | [optional] 
**notes** | **String** |  | [optional] 
**transactionDate** | [**DateTime**](DateTime.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


