//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'member_role.g.dart';

class MemberRole extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ADMIN')
  static const MemberRole ADMIN = _$ADMIN;
  @BuiltValueEnumConst(wireName: r'MEMBER')
  static const MemberRole MEMBER = _$MEMBER;

  static Serializer<MemberRole> get serializer => _$memberRoleSerializer;

  const MemberRole._(String name): super(name);

  static BuiltSet<MemberRole> get values => _$values;
  static MemberRole valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class MemberRoleMixin = Object with _$MemberRoleMixin;

