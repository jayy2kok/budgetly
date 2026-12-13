//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:budgetly_api_client/src/model/category_budget_breakdown.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budget_summary.g.dart';

/// BudgetSummary
///
/// Properties:
/// * [month] - YYYY-MM format
/// * [overallLimit] 
/// * [overallSpent] 
/// * [categoryBreakdowns] 
@BuiltValue()
abstract class BudgetSummary implements Built<BudgetSummary, BudgetSummaryBuilder> {
  /// YYYY-MM format
  @BuiltValueField(wireName: r'month')
  String? get month;

  @BuiltValueField(wireName: r'overallLimit')
  double? get overallLimit;

  @BuiltValueField(wireName: r'overallSpent')
  double? get overallSpent;

  @BuiltValueField(wireName: r'categoryBreakdowns')
  BuiltList<CategoryBudgetBreakdown>? get categoryBreakdowns;

  BudgetSummary._();

  factory BudgetSummary([void updates(BudgetSummaryBuilder b)]) = _$BudgetSummary;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetSummaryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetSummary> get serializer => _$BudgetSummarySerializer();
}

class _$BudgetSummarySerializer implements PrimitiveSerializer<BudgetSummary> {
  @override
  final Iterable<Type> types = const [BudgetSummary, _$BudgetSummary];

  @override
  final String wireName = r'BudgetSummary';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.month != null) {
      yield r'month';
      yield serializers.serialize(
        object.month,
        specifiedType: const FullType(String),
      );
    }
    if (object.overallLimit != null) {
      yield r'overallLimit';
      yield serializers.serialize(
        object.overallLimit,
        specifiedType: const FullType(double),
      );
    }
    if (object.overallSpent != null) {
      yield r'overallSpent';
      yield serializers.serialize(
        object.overallSpent,
        specifiedType: const FullType(double),
      );
    }
    if (object.categoryBreakdowns != null) {
      yield r'categoryBreakdowns';
      yield serializers.serialize(
        object.categoryBreakdowns,
        specifiedType: const FullType(BuiltList, [FullType(CategoryBudgetBreakdown)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BudgetSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetSummaryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'month':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.month = valueDes;
          break;
        case r'overallLimit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.overallLimit = valueDes;
          break;
        case r'overallSpent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.overallSpent = valueDes;
          break;
        case r'categoryBreakdowns':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(CategoryBudgetBreakdown)]),
          ) as BuiltList<CategoryBudgetBreakdown>?;
          if (valueDes == null) continue;
          result.categoryBreakdowns.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BudgetSummary deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetSummaryBuilder();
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


