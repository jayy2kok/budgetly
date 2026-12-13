# budgetly_api_client.model.SmsPattern

## Load the model package
```dart
import 'package:budgetly_api_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**sender** | **String** | SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\", \"ICICIB\") | [optional] 
**template** | **String** | Anchor template with {tokens} | [optional] 
**extractionMap** | [**ExtractionMap**](ExtractionMap.md) |  | [optional] 
**fixedValues** | **BuiltMap&lt;String, String&gt;** | Fixed literal values per field (merchant, accountLast4, bankName, notes). A fixed value wins over the tagged/extracted value; empty means use extraction. | [optional] 
**sampleMessage** | **String** | The original SMS that generated this pattern | [optional] 
**usageCount** | **int** | Global counter of successful matches across all users | [optional] 
**categoryName** | **String** | User-overridden category name for transactions parsed by this template (resolved per family) | [optional] 
**scope** | [**PatternScope**](PatternScope.md) |  | [optional] 
**ownerFamilyGroupId** | **String** | Family that authored this pattern; null for global patterns | [optional] 
**createdByUserId** | **String** | User who authored this pattern; null for LLM-learned global patterns | [optional] 
**source_** | [**PatternSource**](PatternSource.md) |  | [optional] 
**active** | **bool** | Whether the pattern is active (in the registry) | [optional] 
**hiddenForFamily** | **bool** | True when the caller's family has hidden this GLOBAL pattern. Always false for FAMILY-scoped patterns (use `active` there).  | [optional] 
**createdAt** | [**DateTime**](DateTime.md) |  | [optional] 
**updatedAt** | [**DateTime**](DateTime.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


