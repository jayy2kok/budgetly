//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:budgetly_api_client/src/model/transaction.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dashboard_data.g.dart';

/// DashboardData
///
/// Properties:
/// * [monthlyBudgetLimit] 
/// * [totalSpent] 
/// * [leftToSpend] 
/// * [dailyAverage] 
/// * [projectedSpend] 
/// * [estimatedSavings] 
/// * [recentTransactions] 
@BuiltValue()
abstract class DashboardData implements Built<DashboardData, DashboardDataBuilder> {
  @BuiltValueField(wireName: r'monthlyBudgetLimit')
  double? get monthlyBudgetLimit;

  @BuiltValueField(wireName: r'totalSpent')
  double? get totalSpent;

  @BuiltValueField(wireName: r'leftToSpend')
  double? get leftToSpend;

  @BuiltValueField(wireName: r'dailyAverage')
  double? get dailyAverage;

  @BuiltValueField(wireName: r'projectedSpend')
  double? get projectedSpend;

  @BuiltValueField(wireName: r'estimatedSavings')
  double? get estimatedSavings;

  @BuiltValueField(wireName: r'recentTransactions')
  BuiltList<Transaction>? get recentTransactions;

  DashboardData._();

  factory DashboardData([void updates(DashboardDataBuilder b)]) = _$DashboardData;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DashboardDataBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DashboardData> get serializer => _$DashboardDataSerializer();
}

class _$DashboardDataSerializer implements PrimitiveSerializer<DashboardData> {
  @override
  final Iterable<Type> types = const [DashboardData, _$DashboardData];

  @override
  final String wireName = r'DashboardData';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DashboardData object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.monthlyBudgetLimit != null) {
      yield r'monthlyBudgetLimit';
      yield serializers.serialize(
        object.monthlyBudgetLimit,
        specifiedType: const FullType(double),
      );
    }
    if (object.totalSpent != null) {
      yield r'totalSpent';
      yield serializers.serialize(
        object.totalSpent,
        specifiedType: const FullType(double),
      );
    }
    if (object.leftToSpend != null) {
      yield r'leftToSpend';
      yield serializers.serialize(
        object.leftToSpend,
        specifiedType: const FullType(double),
      );
    }
    if (object.dailyAverage != null) {
      yield r'dailyAverage';
      yield serializers.serialize(
        object.dailyAverage,
        specifiedType: const FullType(double),
      );
    }
    if (object.projectedSpend != null) {
      yield r'projectedSpend';
      yield serializers.serialize(
        object.projectedSpend,
        specifiedType: const FullType(double),
      );
    }
    if (object.estimatedSavings != null) {
      yield r'estimatedSavings';
      yield serializers.serialize(
        object.estimatedSavings,
        specifiedType: const FullType(double),
      );
    }
    if (object.recentTransactions != null) {
      yield r'recentTransactions';
      yield serializers.serialize(
        object.recentTransactions,
        specifiedType: const FullType(BuiltList, [FullType(Transaction)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DashboardData object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DashboardDataBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'monthlyBudgetLimit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.monthlyBudgetLimit = valueDes;
          break;
        case r'totalSpent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.totalSpent = valueDes;
          break;
        case r'leftToSpend':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.leftToSpend = valueDes;
          break;
        case r'dailyAverage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.dailyAverage = valueDes;
          break;
        case r'projectedSpend':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.projectedSpend = valueDes;
          break;
        case r'estimatedSavings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.estimatedSavings = valueDes;
          break;
        case r'recentTransactions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(Transaction)]),
          ) as BuiltList<Transaction>?;
          if (valueDes == null) continue;
          result.recentTransactions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DashboardData deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DashboardDataBuilder();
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


