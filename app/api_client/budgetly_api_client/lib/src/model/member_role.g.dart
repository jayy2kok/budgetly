// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_role.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const MemberRole _$ADMIN = const MemberRole._('ADMIN');
const MemberRole _$MEMBER = const MemberRole._('MEMBER');

MemberRole _$valueOf(String name) {
  switch (name) {
    case 'ADMIN':
      return _$ADMIN;
    case 'MEMBER':
      return _$MEMBER;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<MemberRole> _$values = BuiltSet<MemberRole>(const <MemberRole>[
  _$ADMIN,
  _$MEMBER,
]);

class _$MemberRoleMeta {
  const _$MemberRoleMeta();
  MemberRole get ADMIN => _$ADMIN;
  MemberRole get MEMBER => _$MEMBER;
  MemberRole valueOf(String name) => _$valueOf(name);
  BuiltSet<MemberRole> get values => _$values;
}

abstract class _$MemberRoleMixin {
  // ignore: non_constant_identifier_names
  _$MemberRoleMeta get MemberRole => const _$MemberRoleMeta();
}

Serializer<MemberRole> _$memberRoleSerializer = _$MemberRoleSerializer();

class _$MemberRoleSerializer implements PrimitiveSerializer<MemberRole> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ADMIN': 'ADMIN',
    'MEMBER': 'MEMBER',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ADMIN': 'ADMIN',
    'MEMBER': 'MEMBER',
  };

  @override
  final Iterable<Type> types = const <Type>[MemberRole];
  @override
  final String wireName = 'MemberRole';

  @override
  Object serialize(Serializers serializers, MemberRole object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  MemberRole deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      MemberRole.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
