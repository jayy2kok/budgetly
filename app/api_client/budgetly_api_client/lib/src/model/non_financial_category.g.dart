// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'non_financial_category.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const NonFinancialCategory _$OTP = const NonFinancialCategory._('OTP');
const NonFinancialCategory _$PROMO = const NonFinancialCategory._('PROMO');
const NonFinancialCategory _$PERSONAL =
    const NonFinancialCategory._('PERSONAL');
const NonFinancialCategory _$DELIVERY =
    const NonFinancialCategory._('DELIVERY');
const NonFinancialCategory _$UNKNOWN = const NonFinancialCategory._('UNKNOWN');

NonFinancialCategory _$valueOf(String name) {
  switch (name) {
    case 'OTP':
      return _$OTP;
    case 'PROMO':
      return _$PROMO;
    case 'PERSONAL':
      return _$PERSONAL;
    case 'DELIVERY':
      return _$DELIVERY;
    case 'UNKNOWN':
      return _$UNKNOWN;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<NonFinancialCategory> _$values =
    BuiltSet<NonFinancialCategory>(const <NonFinancialCategory>[
  _$OTP,
  _$PROMO,
  _$PERSONAL,
  _$DELIVERY,
  _$UNKNOWN,
]);

class _$NonFinancialCategoryMeta {
  const _$NonFinancialCategoryMeta();
  NonFinancialCategory get OTP => _$OTP;
  NonFinancialCategory get PROMO => _$PROMO;
  NonFinancialCategory get PERSONAL => _$PERSONAL;
  NonFinancialCategory get DELIVERY => _$DELIVERY;
  NonFinancialCategory get UNKNOWN => _$UNKNOWN;
  NonFinancialCategory valueOf(String name) => _$valueOf(name);
  BuiltSet<NonFinancialCategory> get values => _$values;
}

abstract class _$NonFinancialCategoryMixin {
  // ignore: non_constant_identifier_names
  _$NonFinancialCategoryMeta get NonFinancialCategory =>
      const _$NonFinancialCategoryMeta();
}

Serializer<NonFinancialCategory> _$nonFinancialCategorySerializer =
    _$NonFinancialCategorySerializer();

class _$NonFinancialCategorySerializer
    implements PrimitiveSerializer<NonFinancialCategory> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'OTP': 'OTP',
    'PROMO': 'PROMO',
    'PERSONAL': 'PERSONAL',
    'DELIVERY': 'DELIVERY',
    'UNKNOWN': 'UNKNOWN',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'OTP': 'OTP',
    'PROMO': 'PROMO',
    'PERSONAL': 'PERSONAL',
    'DELIVERY': 'DELIVERY',
    'UNKNOWN': 'UNKNOWN',
  };

  @override
  final Iterable<Type> types = const <Type>[NonFinancialCategory];
  @override
  final String wireName = 'NonFinancialCategory';

  @override
  Object serialize(Serializers serializers, NonFinancialCategory object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  NonFinancialCategory deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      NonFinancialCategory.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
