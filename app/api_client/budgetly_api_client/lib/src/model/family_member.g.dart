// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'family_member.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FamilyMember extends FamilyMember {
  @override
  final String? id;
  @override
  final String? userId;
  @override
  final String? familyGroupId;
  @override
  final User? user;
  @override
  final MemberRole? role;
  @override
  final MemberStatus? status;
  @override
  final DateTime? joinedAt;

  factory _$FamilyMember([void Function(FamilyMemberBuilder)? updates]) =>
      (FamilyMemberBuilder()..update(updates))._build();

  _$FamilyMember._(
      {this.id,
      this.userId,
      this.familyGroupId,
      this.user,
      this.role,
      this.status,
      this.joinedAt})
      : super._();
  @override
  FamilyMember rebuild(void Function(FamilyMemberBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FamilyMemberBuilder toBuilder() => FamilyMemberBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FamilyMember &&
        id == other.id &&
        userId == other.userId &&
        familyGroupId == other.familyGroupId &&
        user == other.user &&
        role == other.role &&
        status == other.status &&
        joinedAt == other.joinedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jc(_$hash, familyGroupId.hashCode);
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, joinedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FamilyMember')
          ..add('id', id)
          ..add('userId', userId)
          ..add('familyGroupId', familyGroupId)
          ..add('user', user)
          ..add('role', role)
          ..add('status', status)
          ..add('joinedAt', joinedAt))
        .toString();
  }
}

class FamilyMemberBuilder
    implements Builder<FamilyMember, FamilyMemberBuilder> {
  _$FamilyMember? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  String? _familyGroupId;
  String? get familyGroupId => _$this._familyGroupId;
  set familyGroupId(String? familyGroupId) =>
      _$this._familyGroupId = familyGroupId;

  UserBuilder? _user;
  UserBuilder get user => _$this._user ??= UserBuilder();
  set user(UserBuilder? user) => _$this._user = user;

  MemberRole? _role;
  MemberRole? get role => _$this._role;
  set role(MemberRole? role) => _$this._role = role;

  MemberStatus? _status;
  MemberStatus? get status => _$this._status;
  set status(MemberStatus? status) => _$this._status = status;

  DateTime? _joinedAt;
  DateTime? get joinedAt => _$this._joinedAt;
  set joinedAt(DateTime? joinedAt) => _$this._joinedAt = joinedAt;

  FamilyMemberBuilder() {
    FamilyMember._defaults(this);
  }

  FamilyMemberBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _userId = $v.userId;
      _familyGroupId = $v.familyGroupId;
      _user = $v.user?.toBuilder();
      _role = $v.role;
      _status = $v.status;
      _joinedAt = $v.joinedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FamilyMember other) {
    _$v = other as _$FamilyMember;
  }

  @override
  void update(void Function(FamilyMemberBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FamilyMember build() => _build();

  _$FamilyMember _build() {
    _$FamilyMember _$result;
    try {
      _$result = _$v ??
          _$FamilyMember._(
            id: id,
            userId: userId,
            familyGroupId: familyGroupId,
            user: _user?.build(),
            role: role,
            status: status,
            joinedAt: joinedAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        _user?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'FamilyMember', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
