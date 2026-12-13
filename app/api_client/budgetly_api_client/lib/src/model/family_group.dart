//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'family_group.g.dart';

/// FamilyGroup
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [avatarInitial] 
/// * [defaultCurrency] 
/// * [regionFormat] 
/// * [expenseAlertsEnabled] 
/// * [monthlyBudgetLimit] 
/// * [createdByUserId] 
/// * [createdAt] 
@BuiltValue()
abstract class FamilyGroup implements Built<FamilyGroup, FamilyGroupBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'avatarInitial')
  String? get avatarInitial;

  @BuiltValueField(wireName: r'defaultCurrency')
  String? get defaultCurrency;

  @BuiltValueField(wireName: r'regionFormat')
  String? get regionFormat;

  @BuiltValueField(wireName: r'expenseAlertsEnabled')
  bool? get expenseAlertsEnabled;

  @BuiltValueField(wireName: r'monthlyBudgetLimit')
  double? get monthlyBudgetLimit;

  @BuiltValueField(wireName: r'createdByUserId')
  String? get createdByUserId;

  @BuiltValueField(wireName: r'createdAt')
  DateTime? get createdAt;

  FamilyGroup._();

  factory FamilyGroup([void updates(FamilyGroupBuilder b)]) = _$FamilyGroup;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FamilyGroupBuilder b) => b
      ..defaultCurrency = 'INR'
      ..regionFormat = 'IN'
      ..expenseAlertsEnabled = true;

  @BuiltValueSerializer(custom: true)
  static Serializer<FamilyGroup> get serializer => _$FamilyGroupSerializer();
}

class _$FamilyGroupSerializer implements PrimitiveSerializer<FamilyGroup> {
  @override
  final Iterable<Type> types = const [FamilyGroup, _$FamilyGroup];

  @override
  final String wireName = r'FamilyGroup';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FamilyGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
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
    if (object.regionFormat != null) {
      yield r'regionFormat';
      yield serializers.serialize(
        object.regionFormat,
        specifiedType: const FullType(String),
      );
    }
    if (object.expenseAlertsEnabled != null) {
      yield r'expenseAlertsEnabled';
      yield serializers.serialize(
        object.expenseAlertsEnabled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.monthlyBudgetLimit != null) {
      yield r'monthlyBudgetLimit';
      yield serializers.serialize(
        object.monthlyBudgetLimit,
        specifiedType: const FullType(double),
      );
    }
    if (object.createdByUserId != null) {
      yield r'createdByUserId';
      yield serializers.serialize(
        object.createdByUserId,
        specifiedType: const FullType(String),
      );
    }
    if (object.createdAt != null) {
      yield r'createdAt';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FamilyGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FamilyGroupBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
        case r'regionFormat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.regionFormat = valueDes;
          break;
        case r'expenseAlertsEnabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.expenseAlertsEnabled = valueDes;
          break;
        case r'monthlyBudgetLimit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.monthlyBudgetLimit = valueDes;
          break;
        case r'createdByUserId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.createdByUserId = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.createdAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FamilyGroup deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FamilyGroupBuilder();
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


