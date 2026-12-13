//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'join_family_request.g.dart';

/// JoinFamilyRequest
///
/// Properties:
/// * [inviteCode] 
@BuiltValue()
abstract class JoinFamilyRequest implements Built<JoinFamilyRequest, JoinFamilyRequestBuilder> {
  @BuiltValueField(wireName: r'inviteCode')
  String get inviteCode;

  JoinFamilyRequest._();

  factory JoinFamilyRequest([void updates(JoinFamilyRequestBuilder b)]) = _$JoinFamilyRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(JoinFamilyRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<JoinFamilyRequest> get serializer => _$JoinFamilyRequestSerializer();
}

class _$JoinFamilyRequestSerializer implements PrimitiveSerializer<JoinFamilyRequest> {
  @override
  final Iterable<Type> types = const [JoinFamilyRequest, _$JoinFamilyRequest];

  @override
  final String wireName = r'JoinFamilyRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    JoinFamilyRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'inviteCode';
    yield serializers.serialize(
      object.inviteCode,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    JoinFamilyRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required JoinFamilyRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'inviteCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.inviteCode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  JoinFamilyRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = JoinFamilyRequestBuilder();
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


