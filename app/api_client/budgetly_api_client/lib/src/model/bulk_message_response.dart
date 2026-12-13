//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:budgetly_api_client/src/model/message.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bulk_message_response.g.dart';

/// BulkMessageResponse
///
/// Properties:
/// * [status] 
/// * [acceptedCount] 
/// * [messageIds] 
/// * [messages] 
@BuiltValue()
abstract class BulkMessageResponse implements Built<BulkMessageResponse, BulkMessageResponseBuilder> {
  @BuiltValueField(wireName: r'status')
  String? get status;

  @BuiltValueField(wireName: r'acceptedCount')
  int? get acceptedCount;

  @BuiltValueField(wireName: r'messageIds')
  BuiltList<String>? get messageIds;

  @BuiltValueField(wireName: r'messages')
  BuiltList<Message>? get messages;

  BulkMessageResponse._();

  factory BulkMessageResponse([void updates(BulkMessageResponseBuilder b)]) = _$BulkMessageResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BulkMessageResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BulkMessageResponse> get serializer => _$BulkMessageResponseSerializer();
}

class _$BulkMessageResponseSerializer implements PrimitiveSerializer<BulkMessageResponse> {
  @override
  final Iterable<Type> types = const [BulkMessageResponse, _$BulkMessageResponse];

  @override
  final String wireName = r'BulkMessageResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BulkMessageResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(String),
      );
    }
    if (object.acceptedCount != null) {
      yield r'acceptedCount';
      yield serializers.serialize(
        object.acceptedCount,
        specifiedType: const FullType(int),
      );
    }
    if (object.messageIds != null) {
      yield r'messageIds';
      yield serializers.serialize(
        object.messageIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.messages != null) {
      yield r'messages';
      yield serializers.serialize(
        object.messages,
        specifiedType: const FullType(BuiltList, [FullType(Message)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BulkMessageResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BulkMessageResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        case r'acceptedCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.acceptedCount = valueDes;
          break;
        case r'messageIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.messageIds.replace(valueDes);
          break;
        case r'messages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(Message)]),
          ) as BuiltList<Message>?;
          if (valueDes == null) continue;
          result.messages.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BulkMessageResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BulkMessageResponseBuilder();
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


