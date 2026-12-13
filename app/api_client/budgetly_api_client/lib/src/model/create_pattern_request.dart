//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:budgetly_api_client/src/model/extraction_map.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_pattern_request.g.dart';

/// CreatePatternRequest
///
/// Properties:
/// * [sender] - SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\")
/// * [template] - Anchor template with {tokens} that extracts the tagged spans
/// * [extractionMap] 
/// * [fixedValues] - Fixed literal values per field (merchant, accountLast4, bankName, notes). A fixed value wins over the tagged/extracted value.
/// * [sampleMessage] - The raw SMS the template was authored against
/// * [categoryName] - Optional category override for transactions parsed by this template
@BuiltValue()
abstract class CreatePatternRequest implements Built<CreatePatternRequest, CreatePatternRequestBuilder> {
  /// SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\")
  @BuiltValueField(wireName: r'sender')
  String get sender;

  /// Anchor template with {tokens} that extracts the tagged spans
  @BuiltValueField(wireName: r'template')
  String get template;

  @BuiltValueField(wireName: r'extractionMap')
  ExtractionMap? get extractionMap;

  /// Fixed literal values per field (merchant, accountLast4, bankName, notes). A fixed value wins over the tagged/extracted value.
  @BuiltValueField(wireName: r'fixedValues')
  BuiltMap<String, String>? get fixedValues;

  /// The raw SMS the template was authored against
  @BuiltValueField(wireName: r'sampleMessage')
  String get sampleMessage;

  /// Optional category override for transactions parsed by this template
  @BuiltValueField(wireName: r'categoryName')
  String? get categoryName;

  CreatePatternRequest._();

  factory CreatePatternRequest([void updates(CreatePatternRequestBuilder b)]) = _$CreatePatternRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreatePatternRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreatePatternRequest> get serializer => _$CreatePatternRequestSerializer();
}

class _$CreatePatternRequestSerializer implements PrimitiveSerializer<CreatePatternRequest> {
  @override
  final Iterable<Type> types = const [CreatePatternRequest, _$CreatePatternRequest];

  @override
  final String wireName = r'CreatePatternRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreatePatternRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sender';
    yield serializers.serialize(
      object.sender,
      specifiedType: const FullType(String),
    );
    yield r'template';
    yield serializers.serialize(
      object.template,
      specifiedType: const FullType(String),
    );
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
    yield r'sampleMessage';
    yield serializers.serialize(
      object.sampleMessage,
      specifiedType: const FullType(String),
    );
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
    CreatePatternRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CreatePatternRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'sender':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sender = valueDes;
          break;
        case r'template':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
            specifiedType: const FullType(String),
          ) as String;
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
  CreatePatternRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreatePatternRequestBuilder();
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


