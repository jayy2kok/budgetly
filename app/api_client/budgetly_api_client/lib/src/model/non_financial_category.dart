//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'non_financial_category.g.dart';

/// Classification of a non-financial message (OTP, promo, etc.). Set by the LLM when a message is not a financial transaction; null otherwise.
class NonFinancialCategory extends EnumClass {

  @BuiltValueEnumConst(wireName: r'OTP')
  static const NonFinancialCategory OTP = _$OTP;
  @BuiltValueEnumConst(wireName: r'PROMO')
  static const NonFinancialCategory PROMO = _$PROMO;
  @BuiltValueEnumConst(wireName: r'PERSONAL')
  static const NonFinancialCategory PERSONAL = _$PERSONAL;
  @BuiltValueEnumConst(wireName: r'DELIVERY')
  static const NonFinancialCategory DELIVERY = _$DELIVERY;
  @BuiltValueEnumConst(wireName: r'UNKNOWN')
  static const NonFinancialCategory UNKNOWN = _$UNKNOWN;

  static Serializer<NonFinancialCategory> get serializer => _$nonFinancialCategorySerializer;

  const NonFinancialCategory._(String name): super(name);

  static BuiltSet<NonFinancialCategory> get values => _$values;
  static NonFinancialCategory valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class NonFinancialCategoryMixin = Object with _$NonFinancialCategoryMixin;

