# budgetly_api_client.model.UpdatePatternRequest

## Load the model package
```dart
import 'package:budgetly_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**sender** | **String** | SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\") | [optional] 
**template** | **String** | Anchor template with {tokens} that extracts the tagged spans | [optional] 
**extractionMap** | [**ExtractionMap**](ExtractionMap.md) |  | [optional] 
**fixedValues** | **BuiltMap&lt;String, String&gt;** | Fixed literal values per field (merchant, accountLast4, bankName, notes). Omitted or empty leaves the stored values unchanged; JSON null clears them; a non-empty object replaces them. | [optional] 
**sampleMessage** | **String** | The raw SMS the template was authored against | [optional] 
**categoryName** | **String** | Optional category override for transactions parsed by this template | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


