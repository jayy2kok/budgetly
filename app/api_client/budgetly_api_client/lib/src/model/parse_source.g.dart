// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parse_source.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ParseSource _$REGEX_LOCAL = const ParseSource._('REGEX_LOCAL');
const ParseSource _$LLM_SERVER = const ParseSource._('LLM_SERVER');
const ParseSource _$MANUAL = const ParseSource._('MANUAL');

ParseSource _$valueOf(String name) {
  switch (name) {
    case 'REGEX_LOCAL':
      return _$REGEX_LOCAL;
    case 'LLM_SERVER':
      return _$LLM_SERVER;
    case 'MANUAL':
      return _$MANUAL;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ParseSource> _$values =
    BuiltSet<ParseSource>(const <ParseSource>[
  _$REGEX_LOCAL,
  _$LLM_SERVER,
  _$MANUAL,
]);

class _$ParseSourceMeta {
  const _$ParseSourceMeta();
  ParseSource get REGEX_LOCAL => _$REGEX_LOCAL;
  ParseSource get LLM_SERVER => _$LLM_SERVER;
  ParseSource get MANUAL => _$MANUAL;
  ParseSource valueOf(String name) => _$valueOf(name);
  BuiltSet<ParseSource> get values => _$values;
}

abstract class _$ParseSourceMixin {
  // ignore: non_constant_identifier_names
  _$ParseSourceMeta get ParseSource => const _$ParseSourceMeta();
}

Serializer<ParseSource> _$parseSourceSerializer = _$ParseSourceSerializer();

class _$ParseSourceSerializer implements PrimitiveSerializer<ParseSource> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'REGEX_LOCAL': 'REGEX_LOCAL',
    'LLM_SERVER': 'LLM_SERVER',
    'MANUAL': 'MANUAL',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'REGEX_LOCAL': 'REGEX_LOCAL',
    'LLM_SERVER': 'LLM_SERVER',
    'MANUAL': 'MANUAL',
  };

  @override
  final Iterable<Type> types = const <Type>[ParseSource];
  @override
  final String wireName = 'ParseSource';

  @override
  Object serialize(Serializers serializers, ParseSource object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ParseSource deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ParseSource.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
