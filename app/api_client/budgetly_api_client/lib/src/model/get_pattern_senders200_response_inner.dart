//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'get_pattern_senders200_response_inner.g.dart';

/// GetPatternSenders200ResponseInner
///
/// Properties:
/// * [sender] 
/// * [patternCount] 
@BuiltValue()
abstract class GetPatternSenders200ResponseInner implements Built<GetPatternSenders200ResponseInner, GetPatternSenders200ResponseInnerBuilder> {
  @BuiltValueField(wireName: r'sender')
  String? get sender;

  @BuiltValueField(wireName: r'patternCount')
  int? get patternCount;

  GetPatternSenders200ResponseInner._();

  factory GetPatternSenders200ResponseInner([void updates(GetPatternSenders200ResponseInnerBuilder b)]) = _$GetPatternSenders200ResponseInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GetPatternSenders200ResponseInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GetPatternSenders200ResponseInner> get serializer => _$GetPatternSenders200ResponseInnerSerializer();
}

class _$GetPatternSenders200ResponseInnerSerializer implements PrimitiveSerializer<GetPatternSenders200ResponseInner> {
  @override
  final Iterable<Type> types = const [GetPatternSenders200ResponseInner, _$GetPatternSenders200ResponseInner];

  @override
  final String wireName = r'GetPatternSenders200ResponseInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GetPatternSenders200ResponseInner object, {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    GetPatternSenders200ResponseInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GetPatternSenders200ResponseInnerBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GetPatternSenders200ResponseInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GetPatternSenders200ResponseInnerBuilder();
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


