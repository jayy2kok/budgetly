//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'report_pattern200_response.g.dart';

/// ReportPattern200Response
///
/// Properties:
/// * [patternId] 
/// * [reportCount] 
/// * [removed] - True if pattern was auto-removed due to exceeding report threshold
@BuiltValue()
abstract class ReportPattern200Response implements Built<ReportPattern200Response, ReportPattern200ResponseBuilder> {
  @BuiltValueField(wireName: r'patternId')
  String? get patternId;

  @BuiltValueField(wireName: r'reportCount')
  int? get reportCount;

  /// True if pattern was auto-removed due to exceeding report threshold
  @BuiltValueField(wireName: r'removed')
  bool? get removed;

  ReportPattern200Response._();

  factory ReportPattern200Response([void updates(ReportPattern200ResponseBuilder b)]) = _$ReportPattern200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReportPattern200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReportPattern200Response> get serializer => _$ReportPattern200ResponseSerializer();
}

class _$ReportPattern200ResponseSerializer implements PrimitiveSerializer<ReportPattern200Response> {
  @override
  final Iterable<Type> types = const [ReportPattern200Response, _$ReportPattern200Response];

  @override
  final String wireName = r'ReportPattern200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReportPattern200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.patternId != null) {
      yield r'patternId';
      yield serializers.serialize(
        object.patternId,
        specifiedType: const FullType(String),
      );
    }
    if (object.reportCount != null) {
      yield r'reportCount';
      yield serializers.serialize(
        object.reportCount,
        specifiedType: const FullType(int),
      );
    }
    if (object.removed != null) {
      yield r'removed';
      yield serializers.serialize(
        object.removed,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ReportPattern200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReportPattern200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'patternId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.patternId = valueDes;
          break;
        case r'reportCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.reportCount = valueDes;
          break;
        case r'removed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.removed = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReportPattern200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReportPattern200ResponseBuilder();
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


