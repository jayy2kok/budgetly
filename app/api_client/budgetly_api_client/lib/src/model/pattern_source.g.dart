// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pattern_source.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PatternSource _$LLM = const PatternSource._('LLM');
const PatternSource _$USER = const PatternSource._('USER');

PatternSource _$valueOf(String name) {
  switch (name) {
    case 'LLM':
      return _$LLM;
    case 'USER':
      return _$USER;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PatternSource> _$values =
    BuiltSet<PatternSource>(const <PatternSource>[
  _$LLM,
  _$USER,
]);

class _$PatternSourceMeta {
  const _$PatternSourceMeta();
  PatternSource get LLM => _$LLM;
  PatternSource get USER => _$USER;
  PatternSource valueOf(String name) => _$valueOf(name);
  BuiltSet<PatternSource> get values => _$values;
}

abstract class _$PatternSourceMixin {
  // ignore: non_constant_identifier_names
  _$PatternSourceMeta get PatternSource => const _$PatternSourceMeta();
}

Serializer<PatternSource> _$patternSourceSerializer =
    _$PatternSourceSerializer();

class _$PatternSourceSerializer implements PrimitiveSerializer<PatternSource> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'LLM': 'LLM',
    'USER': 'USER',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'LLM': 'LLM',
    'USER': 'USER',
  };

  @override
  final Iterable<Type> types = const <Type>[PatternSource];
  @override
  final String wireName = 'PatternSource';

  @override
  Object serialize(Serializers serializers, PatternSource object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  PatternSource deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      PatternSource.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
