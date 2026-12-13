//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'pattern_stats_response_top_senders_inner.g.dart';

/// PatternStatsResponseTopSendersInner
///
/// Properties:
/// * [sender] 
/// * [patternCount] 
/// * [totalUsage] 
@BuiltValue()
abstract class PatternStatsResponseTopSendersInner implements Built<PatternStatsResponseTopSendersInner, PatternStatsResponseTopSendersInnerBuilder> {
  @BuiltValueField(wireName: r'sender')
  String? get sender;

  @BuiltValueField(wireName: r'patternCount')
  int? get patternCount;

  @BuiltValueField(wireName: r'totalUsage')
  int? get totalUsage;

  PatternStatsResponseTopSendersInner._();

  factory PatternStatsResponseTopSendersInner([void updates(PatternStatsResponseTopSendersInnerBuilder b)]) = _$PatternStatsResponseTopSendersInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PatternStatsResponseTopSendersInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PatternStatsResponseTopSendersInner> get serializer => _$PatternStatsResponseTopSendersInnerSerializer();
}

class _$PatternStatsResponseTopSendersInnerSerializer implements PrimitiveSerializer<PatternStatsResponseTopSendersInner> {
  @override
  final Iterable<Type> types = const [PatternStatsResponseTopSendersInner, _$PatternStatsResponseTopSendersInner];

  @override
  final String wireName = r'PatternStatsResponseTopSendersInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PatternStatsResponseTopSendersInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.sender != null) {
      yield r'sender';
      yield serializers.serialize(
        object.sender,
        specifiedType: const FullType(String),
      );
    }
    if (object.patternCount != null) {
      yield r'patternCount';
      yield serializers.serialize(
        object.patternCount,
        specifiedType: const FullType(int),
      );
    }
    if (object.totalUsage != null) {
      yield r'totalUsage';
      yield serializers.serialize(
        object.totalUsage,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PatternStatsResponseTopSendersInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PatternStatsResponseTopSendersInnerBuilder result,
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
        case r'patternCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.patternCount = valueDes;
          break;
        case r'totalUsage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.totalUsage = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PatternStatsResponseTopSendersInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PatternStatsResponseTopSendersInnerBuilder();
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


