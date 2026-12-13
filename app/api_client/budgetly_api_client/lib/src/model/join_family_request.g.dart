// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_family_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$JoinFamilyRequest extends JoinFamilyRequest {
  @override
  final String inviteCode;

  factory _$JoinFamilyRequest(
          [void Function(JoinFamilyRequestBuilder)? updates]) =>
      (JoinFamilyRequestBuilder()..update(updates))._build();

  _$JoinFamilyRequest._({required this.inviteCode}) : super._();
  @override
  JoinFamilyRequest rebuild(void Function(JoinFamilyRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  JoinFamilyRequestBuilder toBuilder() =>
      JoinFamilyRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is JoinFamilyRequest && inviteCode == other.inviteCode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, inviteCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'JoinFamilyRequest')
          ..add('inviteCode', inviteCode))
        .toString();
  }
}

class JoinFamilyRequestBuilder
    implements Builder<JoinFamilyRequest, JoinFamilyRequestBuilder> {
  _$JoinFamilyRequest? _$v;

  String? _inviteCode;
  String? get inviteCode => _$this._inviteCode;
  set inviteCode(String? inviteCode) => _$this._inviteCode = inviteCode;

  JoinFamilyRequestBuilder() {
    JoinFamilyRequest._defaults(this);
  }

  JoinFamilyRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _inviteCode = $v.inviteCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(JoinFamilyRequest other) {
    _$v = other as _$JoinFamilyRequest;
  }

  @override
  void update(void Function(JoinFamilyRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  JoinFamilyRequest build() => _build();

  _$JoinFamilyRequest _build() {
    final _$result = _$v ??
        _$JoinFamilyRequest._(
          inviteCode: BuiltValueNullFieldError.checkNotNull(
              inviteCode, r'JoinFamilyRequest', 'inviteCode'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
