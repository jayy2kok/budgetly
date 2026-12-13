# budgetly_api_client.model.UpdateTransactionRequest

## Load the model package
```dart
import 'package:budgetly_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**amount** | **double** |  | [optional] 
**merchant** | **String** |  | [optional] 
**description** | **String** |  | [optional] 
**type** | [**TransactionType**](TransactionType.md) |  | [optional] 
**categoryId** | **String** |  | [optional] 
**splitMethod** | [**SplitMethod**](SplitMethod.md) |  | [optional] 
**splitConfig** | **BuiltMap&lt;String, num&gt;** |  | [optional] 
**accountLast4** | **String** | Last 4 digits of the account/card the transaction was made from | [optional] 
**bankName** | **String** | Bank the account belongs to (e.g. HDFC Bank) | [optional] 
**notes** | **String** |  | [optional] 
**transactionDate** | [**DateTime**](DateTime.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


