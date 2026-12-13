//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'extraction_map.g.dart';

/// Maps literal-anchor capture group names to transaction fields. amount is mandatory; merchant, timestamp, accountLast4 and notes are optional.
///
/// Properties:
/// * [amount] - Capture group name for amount
/// * [merchant] - Capture group name for merchant
/// * [timestamp] - Capture group name for timestamp
/// * [accountLast4] - Capture group name for last 4 digits of account (optional)
/// * [type] - Capture group name for debit/credit type (optional)
/// * [notes] - Capture group name for free-form notes/description (optional)
@BuiltValue()
abstract class ExtractionMap implements Built<ExtractionMap, ExtractionMapBuilder> {
  /// Capture group name for amount
  @BuiltValueField(wireName: r'amount')
  String get amount;

  /// Capture group name for merchant
  @BuiltValueField(wireName: r'merchant')
  String? get merchant;

  /// Capture group name for timestamp
  @BuiltValueField(wireName: r'timestamp')
  String? get timestamp;

  /// Capture group name for last 4 digits of account (optional)
  @BuiltValueField(wireName: r'accountLast4')
  String? get accountLast4;

  /// Capture group name for debit/credit type (optional)
  @BuiltValueField(wireName: r'type')
  String? get type;

  /// Capture group name for free-form notes/description (optional)
  @BuiltValueField(wireName: r'notes')
  String? get notes;

  ExtractionMap._();

  factory ExtractionMap([void updates(ExtractionMapBuilder b)]) = _$ExtractionMap;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ExtractionMapBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ExtractionMap> get serializer => _$ExtractionMapSerializer();
}

class _$ExtractionMapSerializer implements PrimitiveSerializer<ExtractionMap> {
  @override
  final Iterable<Type> types = const [ExtractionMap, _$ExtractionMap];

  @override
  final String wireName = r'ExtractionMap';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ExtractionMap object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(String),
    );
    if (object.merchant != null) {
      yield r'merchant';
      yield serializers.serialize(
        object.merchant,
        specifiedType: const FullType(String),
      );
    }
    if (object.timestamp != null) {
      yield r'timestamp';
      yield serializers.serialize(
        object.timestamp,
        specifiedType: const FullType(String),
      );
    }
    if (object.accountLast4 != null) {
      yield r'accountLast4';
      yield serializers.serialize(
        object.accountLast4,
        specifiedType: const FullType(String),
      );
    }
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(String),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ExtractionMap object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ExtractionMapBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.amount = valueDes;
          break;
        case r'merchant':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.merchant = valueDes;
          break;
        case r'timestamp':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.timestamp = valueDes;
          break;
        case r'accountLast4':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.accountLast4 = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ExtractionMap deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ExtractionMapBuilder();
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


