# budgetly_api_client.model.BulkMessageItem

## Load the model package
```dart
import 'package:budgetly_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**sender** | **String** | SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\") | 
**rawText** | **String** | Full raw SMS text | 
**receivedAt** | [**DateTime**](DateTime.md) | Actual SMS received timestamp (with offset). Falls back to server receipt time if omitted. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


