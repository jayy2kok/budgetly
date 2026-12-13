// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const MemberStatus _$ACTIVE = const MemberStatus._('ACTIVE');
const MemberStatus _$INVITED = const MemberStatus._('INVITED');
const MemberStatus _$REMOVED = const MemberStatus._('REMOVED');

MemberStatus _$valueOf(String name) {
  switch (name) {
    case 'ACTIVE':
      return _$ACTIVE;
    case 'INVITED':
      return _$INVITED;
    case 'REMOVED':
      return _$REMOVED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<MemberStatus> _$values =
    BuiltSet<MemberStatus>(const <MemberStatus>[
  _$ACTIVE,
  _$INVITED,
  _$REMOVED,
]);

class _$MemberStatusMeta {
  const _$MemberStatusMeta();
  MemberStatus get ACTIVE => _$ACTIVE;
  MemberStatus get INVITED => _$INVITED;
  MemberStatus get REMOVED => _$REMOVED;
  MemberStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<MemberStatus> get values => _$values;
}

abstract class _$MemberStatusMixin {
  // ignore: non_constant_identifier_names
  _$MemberStatusMeta get MemberStatus => const _$MemberStatusMeta();
}

Serializer<MemberStatus> _$memberStatusSerializer = _$MemberStatusSerializer();

class _$MemberStatusSerializer implements PrimitiveSerializer<MemberStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ACTIVE': 'ACTIVE',
    'INVITED': 'INVITED',
    'REMOVED': 'REMOVED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ACTIVE': 'ACTIVE',
    'INVITED': 'INVITED',
    'REMOVED': 'REMOVED',
  };

  @override
  final Iterable<Type> types = const <Type>[MemberStatus];
  @override
  final String wireName = 'MemberStatus';

  @override
  Object serialize(Serializers serializers, MemberStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  MemberStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      MemberStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
