// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'source_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SourceType _$MANUAL = const SourceType._('MANUAL');
const SourceType _$REGEX_LOCAL = const SourceType._('REGEX_LOCAL');
const SourceType _$LLM_SERVER = const SourceType._('LLM_SERVER');

SourceType _$valueOf(String name) {
  switch (name) {
    case 'MANUAL':
      return _$MANUAL;
    case 'REGEX_LOCAL':
      return _$REGEX_LOCAL;
    case 'LLM_SERVER':
      return _$LLM_SERVER;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SourceType> _$values = BuiltSet<SourceType>(const <SourceType>[
  _$MANUAL,
  _$REGEX_LOCAL,
  _$LLM_SERVER,
]);

class _$SourceTypeMeta {
  const _$SourceTypeMeta();
  SourceType get MANUAL => _$MANUAL;
  SourceType get REGEX_LOCAL => _$REGEX_LOCAL;
  SourceType get LLM_SERVER => _$LLM_SERVER;
  SourceType valueOf(String name) => _$valueOf(name);
  BuiltSet<SourceType> get values => _$values;
}

abstract class _$SourceTypeMixin {
  // ignore: non_constant_identifier_names
  _$SourceTypeMeta get SourceType => const _$SourceTypeMeta();
}

Serializer<SourceType> _$sourceTypeSerializer = _$SourceTypeSerializer();

class _$SourceTypeSerializer implements PrimitiveSerializer<SourceType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'MANUAL': 'MANUAL',
    'REGEX_LOCAL': 'REGEX_LOCAL',
    'LLM_SERVER': 'LLM_SERVER',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'MANUAL': 'MANUAL',
    'REGEX_LOCAL': 'REGEX_LOCAL',
    'LLM_SERVER': 'LLM_SERVER',
  };

  @override
  final Iterable<Type> types = const <Type>[SourceType];
  @override
  final String wireName = 'SourceType';

  @override
  Object serialize(Serializers serializers, SourceType object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SourceType deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SourceType.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
