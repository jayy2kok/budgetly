# budgetly_api_client.model.Message

## Load the model package
```dart
import 'package:budgetly_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**messageId** | **String** | Unique message identifier | [optional] 
**userId** | **String** |  | [optional] 
**familyGroupId** | **String** |  | [optional] 
**sender** | **String** |  | [optional] 
**rawText** | **String** |  | [optional] 
**status** | [**MessageStatus**](MessageStatus.md) |  | [optional] 
**parseSource** | [**ParseSource**](ParseSource.md) |  | [optional] 
**nonFinancialCategory** | [**NonFinancialCategory**](NonFinancialCategory.md) |  | [optional] 
**matchedPatternId** | **String** | ID of the regex pattern that matched (if parseSource is REGEX_LOCAL) | [optional] 
**parsedTransaction** | [**CreateTransactionRequest**](CreateTransactionRequest.md) |  | [optional] 
**linkedTransactionId** | **String** |  | [optional] 
**receivedAt** | [**DateTime**](DateTime.md) |  | [optional] 
**createdAt** | [**DateTime**](DateTime.md) |  | [optional] 
**errorMessage** | **String** | Reason a FAILED message could not be processed; null otherwise | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


