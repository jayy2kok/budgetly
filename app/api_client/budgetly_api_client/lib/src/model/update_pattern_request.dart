//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:budgetly_api_client/src/model/extraction_map.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_pattern_request.g.dart';

/// UpdatePatternRequest
///
/// Properties:
/// * [sender] - SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\")
/// * [template] - Anchor template with {tokens} that extracts the tagged spans
/// * [extractionMap] 
/// * [fixedValues] - Fixed literal values per field (merchant, accountLast4, bankName, notes). Omitted or empty leaves the stored values unchanged; JSON null clears them; a non-empty object replaces them.
/// * [sampleMessage] - The raw SMS the template was authored against
/// * [categoryName] - Optional category override for transactions parsed by this template
@BuiltValue()
abstract class UpdatePatternRequest implements Built<UpdatePatternRequest, UpdatePatternRequestBuilder> {
  /// SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\")
  @BuiltValueField(wireName: r'sender')
  String? get sender;

  /// Anchor template with {tokens} that extracts the tagged spans
  @BuiltValueField(wireName: r'template')
  String? get template;

  @BuiltValueField(wireName: r'extractionMap')
  ExtractionMap? get extractionMap;

  /// Fixed literal values per field (merchant, accountLast4, bankName, notes). Omitted or empty leaves the stored values unchanged; JSON null clears them; a non-empty object replaces them.
  @BuiltValueField(wireName: r'fixedValues')
  BuiltMap<String, String>? get fixedValues;

  /// The raw SMS the template was authored against
  @BuiltValueField(wireName: r'sampleMessage')
  String? get sampleMessage;

  /// Optional category override for transactions parsed by this template
  @BuiltValueField(wireName: r'categoryName')
  String? get categoryName;

  UpdatePatternRequest._();

  factory UpdatePatternRequest([void updates(UpdatePatternRequestBuilder b)]) = _$UpdatePatternRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdatePatternRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdatePatternRequest> get serializer => _$UpdatePatternRequestSerializer();
}

class _$UpdatePatternRequestSerializer implements PrimitiveSerializer<UpdatePatternRequest> {
  @override
  final Iterable<Type> types = const [UpdatePatternRequest, _$UpdatePatternRequest];

  @override
  final String wireName = r'UpdatePatternRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdatePatternRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.sender != null) {
      yield r'sender';
      yield serializers.serialize(
        object.sender,
        specifiedType: const FullType(String),
      );
    }
    if (object.template != null) {
      yield r'template';
      yield serializers.serialize(
        object.template,
        specifiedType: const FullType(String),
      );
    }
    if (object.extractionMap != null) {
      yield r'extractionMap';
      yield serializers.serialize(
        object.extractionMap,
        specifiedType: const FullType(ExtractionMap),
      );
    }
    if (object.fixedValues != null) {
      yield r'fixedValues';
      yield serializers.serialize(
        object.fixedValues,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
      );
    }
    if (object.sampleMessage != null) {
      yield r'sampleMessage';
      yield serializers.serialize(
        object.sampleMessage,
        specifiedType: const FullType(String),
      );
    }
    if (object.categoryName != null) {
      yield r'categoryName';
      yield serializers.serialize(
        object.categoryName,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdatePatternRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UpdatePatternRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'sender':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sender = valueDes;
          break;
        case r'template':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.template = valueDes;
          break;
        case r'extractionMap':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ExtractionMap),
          ) as ExtractionMap?;
          if (valueDes == null) continue;
          result.extractionMap.replace(valueDes);
          break;
        case r'fixedValues':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(String)]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.fixedValues.replace(valueDes);
          break;
        case r'sampleMessage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sampleMessage = valueDes;
          break;
        case r'categoryName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.categoryName = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UpdatePatternRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdatePatternRequestBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


