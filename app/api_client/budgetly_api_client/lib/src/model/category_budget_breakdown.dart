//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:budgetly_api_client/src/model/category.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'category_budget_breakdown.g.dart';

/// CategoryBudgetBreakdown
///
/// Properties:
/// * [category] 
/// * [budgetLimit] 
/// * [spent] 
/// * [isOverBudget] 
@BuiltValue()
abstract class CategoryBudgetBreakdown implements Built<CategoryBudgetBreakdown, CategoryBudgetBreakdownBuilder> {
  @BuiltValueField(wireName: r'category')
  Category? get category;

  @BuiltValueField(wireName: r'budgetLimit')
  double? get budgetLimit;

  @BuiltValueField(wireName: r'spent')
  double? get spent;

  @BuiltValueField(wireName: r'isOverBudget')
  bool? get isOverBudget;

  CategoryBudgetBreakdown._();

  factory CategoryBudgetBreakdown([void updates(CategoryBudgetBreakdownBuilder b)]) = _$CategoryBudgetBreakdown;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CategoryBudgetBreakdownBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CategoryBudgetBreakdown> get serializer => _$CategoryBudgetBreakdownSerializer();
}

class _$CategoryBudgetBreakdownSerializer implements PrimitiveSerializer<CategoryBudgetBreakdown> {
  @override
  final Iterable<Type> types = const [CategoryBudgetBreakdown, _$CategoryBudgetBreakdown];

  @override
  final String wireName = r'CategoryBudgetBreakdown';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CategoryBudgetBreakdown object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.category != null) {
      yield r'category';
      yield serializers.serialize(
        object.category,
        specifiedType: const FullType(Category),
      );
    }
    if (object.budgetLimit != null) {
      yield r'budgetLimit';
      yield serializers.serialize(
        object.budgetLimit,
        specifiedType: const FullType(double),
      );
    }
    if (object.spent != null) {
      yield r'spent';
      yield serializers.serialize(
        object.spent,
        specifiedType: const FullType(double),
      );
    }
    if (object.isOverBudget != null) {
      yield r'isOverBudget';
      yield serializers.serialize(
        object.isOverBudget,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CategoryBudgetBreakdown object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CategoryBudgetBreakdownBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Category),
          ) as Category?;
          if (valueDes == null) continue;
          result.category.replace(valueDes);
          break;
        case r'budgetLimit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.budgetLimit = valueDes;
          break;
        case r'spent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.spent = valueDes;
          break;
        case r'isOverBudget':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isOverBudget = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CategoryBudgetBreakdown deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CategoryBudgetBreakdownBuilder();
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


