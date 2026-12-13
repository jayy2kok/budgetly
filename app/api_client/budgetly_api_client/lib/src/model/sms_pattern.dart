//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:budgetly_api_client/src/model/extraction_map.dart';
import 'package:built_collection/built_collection.dart';
import 'package:budgetly_api_client/src/model/pattern_scope.dart';
import 'package:budgetly_api_client/src/model/pattern_source.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sms_pattern.g.dart';

/// SmsPattern
///
/// Properties:
/// * [id] 
/// * [sender] - SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\", \"ICICIB\")
/// * [template] - Anchor template with {tokens}
/// * [extractionMap] 
/// * [fixedValues] - Fixed literal values per field (merchant, accountLast4, bankName, notes). A fixed value wins over the tagged/extracted value; empty means use extraction.
/// * [sampleMessage] - The original SMS that generated this pattern
/// * [usageCount] - Global counter of successful matches across all users
/// * [categoryName] - User-overridden category name for transactions parsed by this template (resolved per family)
/// * [scope] 
/// * [ownerFamilyGroupId] - Family that authored this pattern; null for global patterns
/// * [createdByUserId] - User who authored this pattern; null for LLM-learned global patterns
/// * [source_] 
/// * [active] - Whether the pattern is active (in the registry)
/// * [hiddenForFamily] - True when the caller's family has hidden this GLOBAL pattern. Always false for FAMILY-scoped patterns (use `active` there). 
/// * [createdAt] 
/// * [updatedAt] 
@BuiltValue()
abstract class SmsPattern implements Built<SmsPattern, SmsPatternBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  /// SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\", \"ICICIB\")
  @BuiltValueField(wireName: r'sender')
  String? get sender;

  /// Anchor template with {tokens}
  @BuiltValueField(wireName: r'template')
  String? get template;

  @BuiltValueField(wireName: r'extractionMap')
  ExtractionMap? get extractionMap;

  /// Fixed literal values per field (merchant, accountLast4, bankName, notes). A fixed value wins over the tagged/extracted value; empty means use extraction.
  @BuiltValueField(wireName: r'fixedValues')
  BuiltMap<String, String>? get fixedValues;

  /// The original SMS that generated this pattern
  @BuiltValueField(wireName: r'sampleMessage')
  String? get sampleMessage;

  /// Global counter of successful matches across all users
  @BuiltValueField(wireName: r'usageCount')
  int? get usageCount;

  /// User-overridden category name for transactions parsed by this template (resolved per family)
  @BuiltValueField(wireName: r'categoryName')
  String? get categoryName;

  @BuiltValueField(wireName: r'scope')
  PatternScope? get scope;
  // enum scopeEnum {  GLOBAL,  FAMILY,  };

  /// Family that authored this pattern; null for global patterns
  @BuiltValueField(wireName: r'ownerFamilyGroupId')
  String? get ownerFamilyGroupId;

  /// User who authored this pattern; null for LLM-learned global patterns
  @BuiltValueField(wireName: r'createdByUserId')
  String? get createdByUserId;

  @BuiltValueField(wireName: r'source')
  PatternSource? get source_;
  // enum source_Enum {  LLM,  USER,  };

  /// Whether the pattern is active (in the registry)
  @BuiltValueField(wireName: r'active')
  bool? get active;

  /// True when the caller's family has hidden this GLOBAL pattern. Always false for FAMILY-scoped patterns (use `active` there). 
  @BuiltValueField(wireName: r'hiddenForFamily')
  bool? get hiddenForFamily;

  @BuiltValueField(wireName: r'createdAt')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updatedAt')
  DateTime? get updatedAt;

  SmsPattern._();

  factory SmsPattern([void updates(SmsPatternBuilder b)]) = _$SmsPattern;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SmsPatternBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SmsPattern> get serializer => _$SmsPatternSerializer();
}

class _$SmsPatternSerializer implements PrimitiveSerializer<SmsPattern> {
  @override
  final Iterable<Type> types = const [SmsPattern, _$SmsPattern];

  @override
  final String wireName = r'SmsPattern';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SmsPattern object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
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
    if (object.usageCount != null) {
      yield r'usageCount';
      yield serializers.serialize(
        object.usageCount,
        specifiedType: const FullType(int),
      );
    }
    if (object.categoryName != null) {
      yield r'categoryName';
      yield serializers.serialize(
        object.categoryName,
        specifiedType: const FullType(String),
      );
    }
    if (object.scope != null) {
      yield r'scope';
      yield serializers.serialize(
        object.scope,
        specifiedType: const FullType(PatternScope),
      );
    }
    if (object.ownerFamilyGroupId != null) {
      yield r'ownerFamilyGroupId';
      yield serializers.serialize(
        object.ownerFamilyGroupId,
        specifiedType: const FullType(String),
      );
    }
    if (object.createdByUserId != null) {
      yield r'createdByUserId';
      yield serializers.serialize(
        object.createdByUserId,
        specifiedType: const FullType(String),
      );
    }
    if (object.source_ != null) {
      yield r'source';
      yield serializers.serialize(
        object.source_,
        specifiedType: const FullType(PatternSource),
      );
    }
    if (object.active != null) {
      yield r'active';
      yield serializers.serialize(
        object.active,
        specifiedType: const FullType(bool),
      );
    }
    if (object.hiddenForFamily != null) {
      yield r'hiddenForFamily';
      yield serializers.serialize(
        object.hiddenForFamily,
        specifiedType: const FullType(bool),
      );
    }
    if (object.createdAt != null) {
      yield r'createdAt';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.updatedAt != null) {
      yield r'updatedAt';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SmsPattern object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SmsPatternBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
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
        case r'usageCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.usageCount = valueDes;
          break;
        case r'categoryName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.categoryName = valueDes;
          break;
        case r'scope':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(PatternScope),
          ) as PatternScope?;
          if (valueDes == null) continue;
          result.scope = valueDes;
          break;
        case r'ownerFamilyGroupId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.ownerFamilyGroupId = valueDes;
          break;
        case r'createdByUserId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.createdByUserId = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(PatternSource),
          ) as PatternSource?;
          if (valueDes == null) continue;
          result.source_ = valueDes;
          break;
        case r'active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.active = valueDes;
          break;
        case r'hiddenForFamily':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.hiddenForFamily = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.createdAt = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SmsPattern deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SmsPatternBuilder();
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


