// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TransactionType _$EXPENSE = const TransactionType._('EXPENSE');
const TransactionType _$INCOME = const TransactionType._('INCOME');
const TransactionType _$SUBSCRIPTION = const TransactionType._('SUBSCRIPTION');

TransactionType _$valueOf(String name) {
  switch (name) {
    case 'EXPENSE':
      return _$EXPENSE;
    case 'INCOME':
      return _$INCOME;
    case 'SUBSCRIPTION':
      return _$SUBSCRIPTION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TransactionType> _$values =
    BuiltSet<TransactionType>(const <TransactionType>[
  _$EXPENSE,
  _$INCOME,
  _$SUBSCRIPTION,
]);

class _$TransactionTypeMeta {
  const _$TransactionTypeMeta();
  TransactionType get EXPENSE => _$EXPENSE;
  TransactionType get INCOME => _$INCOME;
  TransactionType get SUBSCRIPTION => _$SUBSCRIPTION;
  TransactionType valueOf(String name) => _$valueOf(name);
  BuiltSet<TransactionType> get values => _$values;
}

abstract class _$TransactionTypeMixin {
  // ignore: non_constant_identifier_names
  _$TransactionTypeMeta get TransactionType => const _$TransactionTypeMeta();
}

Serializer<TransactionType> _$transactionTypeSerializer =
    _$TransactionTypeSerializer();

class _$TransactionTypeSerializer
    implements PrimitiveSerializer<TransactionType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'EXPENSE': 'EXPENSE',
    'INCOME': 'INCOME',
    'SUBSCRIPTION': 'SUBSCRIPTION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'EXPENSE': 'EXPENSE',
    'INCOME': 'INCOME',
    'SUBSCRIPTION': 'SUBSCRIPTION',
  };

  @override
  final Iterable<Type> types = const <Type>[TransactionType];
  @override
  final String wireName = 'TransactionType';

  @override
  Object serialize(Serializers serializers, TransactionType object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TransactionType deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TransactionType.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
