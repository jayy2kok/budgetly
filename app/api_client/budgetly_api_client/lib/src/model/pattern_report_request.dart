//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'pattern_report_request.g.dart';

/// PatternReportRequest
///
/// Properties:
/// * [reason] - Why the pattern is incorrect (e.g. \"Extracted wrong amount\", \"Wrong merchant\")
/// * [sampleMessage] - The SMS text that was incorrectly parsed
@BuiltValue()
abstract class PatternReportRequest implements Built<PatternReportRequest, PatternReportRequestBuilder> {
  /// Why the pattern is incorrect (e.g. \"Extracted wrong amount\", \"Wrong merchant\")
  @BuiltValueField(wireName: r'reason')
  String get reason;

  /// The SMS text that was incorrectly parsed
  @BuiltValueField(wireName: r'sampleMessage')
  String? get sampleMessage;

  PatternReportRequest._();

  factory PatternReportRequest([void updates(PatternReportRequestBuilder b)]) = _$PatternReportRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PatternReportRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PatternReportRequest> get serializer => _$PatternReportRequestSerializer();
}

class _$PatternReportRequestSerializer implements PrimitiveSerializer<PatternReportRequest> {
  @override
  final Iterable<Type> types = const [PatternReportRequest, _$PatternReportRequest];

  @override
  final String wireName = r'PatternReportRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PatternReportRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    if (object.sampleMessage != null) {
      yield r'sampleMessage';
      yield serializers.serialize(
        object.sampleMessage,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PatternReportRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PatternReportRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'sampleMessage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sampleMessage = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PatternReportRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PatternReportRequestBuilder();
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


