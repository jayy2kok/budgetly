//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bulk_message_item.g.dart';

/// BulkMessageItem
///
/// Properties:
/// * [sender] - SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\")
/// * [rawText] - Full raw SMS text
/// * [receivedAt] - Actual SMS received timestamp (with offset). Falls back to server receipt time if omitted.
@BuiltValue()
abstract class BulkMessageItem implements Built<BulkMessageItem, BulkMessageItemBuilder> {
  /// SMS sender ID (e.g. \"HDFCBK\", \"SBIUPI\")
  @BuiltValueField(wireName: r'sender')
  String get sender;

  /// Full raw SMS text
  @BuiltValueField(wireName: r'rawText')
  String get rawText;

  /// Actual SMS received timestamp (with offset). Falls back to server receipt time if omitted.
  @BuiltValueField(wireName: r'receivedAt')
  DateTime? get receivedAt;

  BulkMessageItem._();

  factory BulkMessageItem([void updates(BulkMessageItemBuilder b)]) = _$BulkMessageItem;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BulkMessageItemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BulkMessageItem> get serializer => _$BulkMessageItemSerializer();
}

class _$BulkMessageItemSerializer implements PrimitiveSerializer<BulkMessageItem> {
  @override
  final Iterable<Type> types = const [BulkMessageItem, _$BulkMessageItem];

  @override
  final String wireName = r'BulkMessageItem';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BulkMessageItem object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sender';
    yield serializers.serialize(
      object.sender,
      specifiedType: const FullType(String),
    );
    yield r'rawText';
    yield serializers.serialize(
      object.rawText,
      specifiedType: const FullType(String),
    );
    if (object.receivedAt != null) {
      yield r'receivedAt';
      yield serializers.serialize(
        object.receivedAt,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BulkMessageItem object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BulkMessageItemBuilder result,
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
        case r'rawText':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.rawText = valueDes;
          break;
        case r'receivedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.receivedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BulkMessageItem deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BulkMessageItemBuilder();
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


