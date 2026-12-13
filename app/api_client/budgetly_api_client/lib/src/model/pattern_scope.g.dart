// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pattern_scope.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PatternScope _$GLOBAL = const PatternScope._('GLOBAL');
const PatternScope _$FAMILY = const PatternScope._('FAMILY');

PatternScope _$valueOf(String name) {
  switch (name) {
    case 'GLOBAL':
      return _$GLOBAL;
    case 'FAMILY':
      return _$FAMILY;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PatternScope> _$values =
    BuiltSet<PatternScope>(const <PatternScope>[
  _$GLOBAL,
  _$FAMILY,
]);

class _$PatternScopeMeta {
  const _$PatternScopeMeta();
  PatternScope get GLOBAL => _$GLOBAL;
  PatternScope get FAMILY => _$FAMILY;
  PatternScope valueOf(String name) => _$valueOf(name);
  BuiltSet<PatternScope> get values => _$values;
}

abstract class _$PatternScopeMixin {
  // ignore: non_constant_identifier_names
  _$PatternScopeMeta get PatternScope => const _$PatternScopeMeta();
}

Serializer<PatternScope> _$patternScopeSerializer = _$PatternScopeSerializer();

class _$PatternScopeSerializer implements PrimitiveSerializer<PatternScope> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'GLOBAL': 'GLOBAL',
    'FAMILY': 'FAMILY',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'GLOBAL': 'GLOBAL',
    'FAMILY': 'FAMILY',
  };

  @override
  final Iterable<Type> types = const <Type>[PatternScope];
  @override
  final String wireName = 'PatternScope';

  @override
  Object serialize(Serializers serializers, PatternScope object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  PatternScope deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      PatternScope.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
