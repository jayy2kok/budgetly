// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'split_method.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SplitMethod _$PERSONAL = const SplitMethod._('PERSONAL');
const SplitMethod _$PERCENT = const SplitMethod._('PERCENT');
const SplitMethod _$SHARE = const SplitMethod._('SHARE');

SplitMethod _$valueOf(String name) {
  switch (name) {
    case 'PERSONAL':
      return _$PERSONAL;
    case 'PERCENT':
      return _$PERCENT;
    case 'SHARE':
      return _$SHARE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SplitMethod> _$values =
    BuiltSet<SplitMethod>(const <SplitMethod>[
  _$PERSONAL,
  _$PERCENT,
  _$SHARE,
]);

class _$SplitMethodMeta {
  const _$SplitMethodMeta();
  SplitMethod get PERSONAL => _$PERSONAL;
  SplitMethod get PERCENT => _$PERCENT;
  SplitMethod get SHARE => _$SHARE;
  SplitMethod valueOf(String name) => _$valueOf(name);
  BuiltSet<SplitMethod> get values => _$values;
}

abstract class _$SplitMethodMixin {
  // ignore: non_constant_identifier_names
  _$SplitMethodMeta get SplitMethod => const _$SplitMethodMeta();
}

Serializer<SplitMethod> _$splitMethodSerializer = _$SplitMethodSerializer();

class _$SplitMethodSerializer implements PrimitiveSerializer<SplitMethod> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PERSONAL': 'PERSONAL',
    'PERCENT': 'PERCENT',
    'SHARE': 'SHARE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PERSONAL': 'PERSONAL',
    'PERCENT': 'PERCENT',
    'SHARE': 'SHARE',
  };

  @override
  final Iterable<Type> types = const <Type>[SplitMethod];
  @override
  final String wireName = 'SplitMethod';

  @override
  Object serialize(Serializers serializers, SplitMethod object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SplitMethod deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SplitMethod.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
