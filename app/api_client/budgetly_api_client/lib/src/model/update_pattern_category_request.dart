//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_pattern_category_request.g.dart';

/// UpdatePatternCategoryRequest
///
/// Properties:
/// * [categoryName] - Category override to set, or null/blank to clear
@BuiltValue()
abstract class UpdatePatternCategoryRequest implements Built<UpdatePatternCategoryRequest, UpdatePatternCategoryRequestBuilder> {
  /// Category override to set, or null/blank to clear
  @BuiltValueField(wireName: r'categoryName')
  String? get categoryName;

  UpdatePatternCategoryRequest._();

  factory UpdatePatternCategoryRequest([void updates(UpdatePatternCategoryRequestBuilder b)]) = _$UpdatePatternCategoryRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdatePatternCategoryRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdatePatternCategoryRequest> get serializer => _$UpdatePatternCategoryRequestSerializer();
}

class _$UpdatePatternCategoryRequestSerializer implements PrimitiveSerializer<UpdatePatternCategoryRequest> {
  @override
  final Iterable<Type> types = const [UpdatePatternCategoryRequest, _$UpdatePatternCategoryRequest];

  @override
  final String wireName = r'UpdatePatternCategoryRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdatePatternCategoryRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.categoryName != null) {
      yield r'categoryName';
      yield serializers.serialize(
        object.categoryName,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdatePatternCategoryRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UpdatePatternCategoryRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categoryName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.categoryName = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UpdatePatternCategoryRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdatePatternCategoryRequestBuilder();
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


