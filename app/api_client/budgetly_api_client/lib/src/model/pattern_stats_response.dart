//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:budgetly_api_client/src/model/pattern_stats_response_top_senders_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'pattern_stats_response.g.dart';

/// PatternStatsResponse
///
/// Properties:
/// * [totalPatterns] 
/// * [totalSenders] 
/// * [totalUsage] - Sum of all pattern usage counts
/// * [topSenders] 
@BuiltValue()
abstract class PatternStatsResponse implements Built<PatternStatsResponse, PatternStatsResponseBuilder> {
  @BuiltValueField(wireName: r'totalPatterns')
  int? get totalPatterns;

  @BuiltValueField(wireName: r'totalSenders')
  int? get totalSenders;

  /// Sum of all pattern usage counts
  @BuiltValueField(wireName: r'totalUsage')
  int? get totalUsage;

  @BuiltValueField(wireName: r'topSenders')
  BuiltList<PatternStatsResponseTopSendersInner>? get topSenders;

  PatternStatsResponse._();

  factory PatternStatsResponse([void updates(PatternStatsResponseBuilder b)]) = _$PatternStatsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PatternStatsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PatternStatsResponse> get serializer => _$PatternStatsResponseSerializer();
}

class _$PatternStatsResponseSerializer implements PrimitiveSerializer<PatternStatsResponse> {
  @override
  final Iterable<Type> types = const [PatternStatsResponse, _$PatternStatsResponse];

  @override
  final String wireName = r'PatternStatsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PatternStatsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.totalPatterns != null) {
      yield r'totalPatterns';
      yield serializers.serialize(
        object.totalPatterns,
        specifiedType: const FullType(int),
      );
    }
    if (object.totalSenders != null) {
      yield r'totalSenders';
      yield serializers.serialize(
        object.totalSenders,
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
    if (object.topSenders != null) {
      yield r'topSenders';
      yield serializers.serialize(
        object.topSenders,
        specifiedType: const FullType(BuiltList, [FullType(PatternStatsResponseTopSendersInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PatternStatsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PatternStatsResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'totalPatterns':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.totalPatterns = valueDes;
          break;
        case r'totalSenders':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.totalSenders = valueDes;
          break;
        case r'totalUsage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.totalUsage = valueDes;
          break;
        case r'topSenders':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(PatternStatsResponseTopSendersInner)]),
          ) as BuiltList<PatternStatsResponseTopSendersInner>?;
          if (valueDes == null) continue;
          result.topSenders.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PatternStatsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PatternStatsResponseBuilder();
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


