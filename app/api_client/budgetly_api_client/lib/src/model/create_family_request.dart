//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_family_request.g.dart';

/// CreateFamilyRequest
///
/// Properties:
/// * [name] 
/// * [avatarInitial] 
/// * [defaultCurrency] 
/// * [monthlyBudgetLimit] 
@BuiltValue()
abstract class CreateFamilyRequest implements Built<CreateFamilyRequest, CreateFamilyRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'avatarInitial')
  String? get avatarInitial;

  @BuiltValueField(wireName: r'defaultCurrency')
  String? get defaultCurrency;

  @BuiltValueField(wireName: r'monthlyBudgetLimit')
  double? get monthlyBudgetLimit;

  CreateFamilyRequest._();

  factory CreateFamilyRequest([void updates(CreateFamilyRequestBuilder b)]) = _$CreateFamilyRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreateFamilyRequestBuilder b) => b
      ..defaultCurrency = 'INR';

  @BuiltValueSerializer(custom: true)
  static Serializer<CreateFamilyRequest> get serializer => _$CreateFamilyRequestSerializer();
}

class _$CreateFamilyRequestSerializer implements PrimitiveSerializer<CreateFamilyRequest> {
  @override
  final Iterable<Type> types = const [CreateFamilyRequest, _$CreateFamilyRequest];

  @override
  final String wireName = r'CreateFamilyRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreateFamilyRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.avatarInitial != null) {
      yield r'avatarInitial';
      yield serializers.serialize(
        object.avatarInitial,
        specifiedType: const FullType(String),
      );
    }
    if (object.defaultCurrency != null) {
      yield r'defaultCurrency';
      yield serializers.serialize(
        object.defaultCurrency,
        specifiedType: const FullType(String),
      );
    }
    if (object.monthlyBudgetLimit != null) {
      yield r'monthlyBudgetLimit';
      yield serializers.serialize(
        object.monthlyBudgetLimit,
        specifiedType: const FullType(double),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CreateFamilyRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CreateFamilyRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'avatarInitial':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.avatarInitial = valueDes;
          break;
        case r'defaultCurrency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.defaultCurrency = valueDes;
          break;
        case r'monthlyBudgetLimit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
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
  CreateFamilyRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreateFamilyRequestBuilder();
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


