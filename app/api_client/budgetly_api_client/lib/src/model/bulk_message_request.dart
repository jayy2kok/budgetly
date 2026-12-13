//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:budgetly_api_client/src/model/bulk_message_item.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bulk_message_request.g.dart';

/// BulkMessageRequest
///
/// Properties:
/// * [familyGroupId] 
/// * [messages] 
@BuiltValue()
abstract class BulkMessageRequest implements Built<BulkMessageRequest, BulkMessageRequestBuilder> {
  @BuiltValueField(wireName: r'familyGroupId')
  String? get familyGroupId;

  @BuiltValueField(wireName: r'messages')
  BuiltList<BulkMessageItem> get messages;

  BulkMessageRequest._();

  factory BulkMessageRequest([void updates(BulkMessageRequestBuilder b)]) = _$BulkMessageRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BulkMessageRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BulkMessageRequest> get serializer => _$BulkMessageRequestSerializer();
}

class _$BulkMessageRequestSerializer implements PrimitiveSerializer<BulkMessageRequest> {
  @override
  final Iterable<Type> types = const [BulkMessageRequest, _$BulkMessageRequest];

  @override
  final String wireName = r'BulkMessageRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BulkMessageRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.familyGroupId != null) {
      yield r'familyGroupId';
      yield serializers.serialize(
        object.familyGroupId,
        specifiedType: const FullType(String),
      );
    }
    yield r'messages';
    yield serializers.serialize(
      object.messages,
      specifiedType: const FullType(BuiltList, [FullType(BulkMessageItem)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BulkMessageRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BulkMessageRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'familyGroupId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.familyGroupId = valueDes;
          break;
        case r'messages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BulkMessageItem)]),
          ) as BuiltList<BulkMessageItem>;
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
  BulkMessageRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BulkMessageRequestBuilder();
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


