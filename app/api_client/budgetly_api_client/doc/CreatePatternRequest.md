# budgetly_api_client.model.CreatePatternRequest

## Load the model package
```dart
import 'package:budgetly_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**sender** | **String** | SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\") | 
**template** | **String** | Anchor template with {tokens} that extracts the tagged spans | 
**extractionMap** | [**ExtractionMap**](ExtractionMap.md) |  | [optional] 
**fixedValues** | **BuiltMap&lt;String, String&gt;** | Fixed literal values per field (merchant, accountLast4, bankName, notes). A fixed value wins over the tagged/extracted value. | [optional] 
**sampleMessage** | **String** | The raw SMS the template was authored against | 
**categoryName** | **String** | Optional category override for transactions parsed by this template | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


