//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rejected_pattern.g.dart';

/// RejectedPattern
///
/// Properties:
/// * [id] 
/// * [patternId] 
/// * [template] - Snapshot of the rejected template
/// * [sampleMessage] 
/// * [reportedByUserIds] 
/// * [reportCount] 
/// * [rejectedAt] 
@BuiltValue()
abstract class RejectedPattern implements Built<RejectedPattern, RejectedPatternBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'patternId')
  String? get patternId;

  /// Snapshot of the rejected template
  @BuiltValueField(wireName: r'template')
  String? get template;

  @BuiltValueField(wireName: r'sampleMessage')
  String? get sampleMessage;

  @BuiltValueField(wireName: r'reportedByUserIds')
  BuiltList<String>? get reportedByUserIds;

  @BuiltValueField(wireName: r'reportCount')
  int? get reportCount;

  @BuiltValueField(wireName: r'rejectedAt')
  DateTime? get rejectedAt;

  RejectedPattern._();

  factory RejectedPattern([void updates(RejectedPatternBuilder b)]) = _$RejectedPattern;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RejectedPatternBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RejectedPattern> get serializer => _$RejectedPatternSerializer();
}

class _$RejectedPatternSerializer implements PrimitiveSerializer<RejectedPattern> {
  @override
  final Iterable<Type> types = const [RejectedPattern, _$RejectedPattern];

  @override
  final String wireName = r'RejectedPattern';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RejectedPattern object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.patternId != null) {
      yield r'patternId';
      yield serializers.serialize(
        object.patternId,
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
    if (object.sampleMessage != null) {
      yield r'sampleMessage';
      yield serializers.serialize(
        object.sampleMessage,
        specifiedType: const FullType(String),
      );
    }
    if (object.reportedByUserIds != null) {
      yield r'reportedByUserIds';
      yield serializers.serialize(
        object.reportedByUserIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.reportCount != null) {
      yield r'reportCount';
      yield serializers.serialize(
        object.reportCount,
        specifiedType: const FullType(int),
      );
    }
    if (object.rejectedAt != null) {
      yield r'rejectedAt';
      yield serializers.serialize(
        object.rejectedAt,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RejectedPattern object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RejectedPatternBuilder result,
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
        case r'patternId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.patternId = valueDes;
          break;
        case r'template':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.template = valueDes;
          break;
        case r'sampleMessage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sampleMessage = valueDes;
          break;
        case r'reportedByUserIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.reportedByUserIds.replace(valueDes);
          break;
        case r'reportCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.reportCount = valueDes;
          break;
        case r'rejectedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.rejectedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RejectedPattern deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RejectedPatternBuilder();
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


