//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_budget_request.g.dart';

/// UpdateBudgetRequest
///
/// Properties:
/// * [monthlyBudgetLimit] 
@BuiltValue()
abstract class UpdateBudgetRequest implements Built<UpdateBudgetRequest, UpdateBudgetRequestBuilder> {
  @BuiltValueField(wireName: r'monthlyBudgetLimit')
  double get monthlyBudgetLimit;

  UpdateBudgetRequest._();

  factory UpdateBudgetRequest([void updates(UpdateBudgetRequestBuilder b)]) = _$UpdateBudgetRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdateBudgetRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdateBudgetRequest> get serializer => _$UpdateBudgetRequestSerializer();
}

class _$UpdateBudgetRequestSerializer implements PrimitiveSerializer<UpdateBudgetRequest> {
  @override
  final Iterable<Type> types = const [UpdateBudgetRequest, _$UpdateBudgetRequest];

  @override
  final String wireName = r'UpdateBudgetRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdateBudgetRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'monthlyBudgetLimit';
    yield serializers.serialize(
      object.monthlyBudgetLimit,
      specifiedType: const FullType(double),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdateBudgetRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UpdateBudgetRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'monthlyBudgetLimit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(double),
          ) as double;
          result.monthlyBudgetLimit = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UpdateBudgetRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdateBudgetRequestBuilder();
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


