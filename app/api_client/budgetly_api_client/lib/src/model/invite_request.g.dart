// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invite_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const InviteRequestMethodEnum _$inviteRequestMethodEnum_EMAIL =
    const InviteRequestMethodEnum._('EMAIL');
const InviteRequestMethodEnum _$inviteRequestMethodEnum_LINK =
    const InviteRequestMethodEnum._('LINK');
const InviteRequestMethodEnum _$inviteRequestMethodEnum_QR =
    const InviteRequestMethodEnum._('QR');

InviteRequestMethodEnum _$inviteRequestMethodEnumValueOf(String name) {
  switch (name) {
    case 'EMAIL':
      return _$inviteRequestMethodEnum_EMAIL;
    case 'LINK':
      return _$inviteRequestMethodEnum_LINK;
    case 'QR':
      return _$inviteRequestMethodEnum_QR;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<InviteRequestMethodEnum> _$inviteRequestMethodEnumValues =
    BuiltSet<InviteRequestMethodEnum>(const <InviteRequestMethodEnum>[
  _$inviteRequestMethodEnum_EMAIL,
  _$inviteRequestMethodEnum_LINK,
  _$inviteRequestMethodEnum_QR,
]);

Serializer<InviteRequestMethodEnum> _$inviteRequestMethodEnumSerializer =
    _$InviteRequestMethodEnumSerializer();

class _$InviteRequestMethodEnumSerializer
    implements PrimitiveSerializer<InviteRequestMethodEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'EMAIL': 'EMAIL',
    'LINK': 'LINK',
    'QR': 'QR',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'EMAIL': 'EMAIL',
    'LINK': 'LINK',
    'QR': 'QR',
  };

  @override
  final Iterable<Type> types = const <Type>[InviteRequestMethodEnum];
  @override
  final String wireName = 'InviteRequestMethodEnum';

  @override
  Object serialize(Serializers serializers, InviteRequestMethodEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  InviteRequestMethodEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      InviteRequestMethodEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$InviteRequest extends InviteRequest {
  @override
  final String? email;
  @override
  final InviteRequestMethodEnum? method;

  factory _$InviteRequest([void Function(InviteRequestBuilder)? updates]) =>
      (InviteRequestBuilder()..update(updates))._build();

  _$InviteRequest._({this.email, this.method}) : super._();
  @override
  InviteRequest rebuild(void Function(InviteRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InviteRequestBuilder toBuilder() => InviteRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InviteRequest &&
        email == other.email &&
        method == other.method;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, method.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InviteRequest')
          ..add('email', email)
          ..add('method', method))
        .toString();
  }
}

class InviteRequestBuilder
    implements Builder<InviteRequest, InviteRequestBuilder> {
  _$InviteRequest? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  InviteRequestMethodEnum? _method;
  InviteRequestMethodEnum? get method => _$this._method;
  set method(InviteRequestMethodEnum? method) => _$this._method = method;

  InviteRequestBuilder() {
    InviteRequest._defaults(this);
  }

  InviteRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _method = $v.method;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InviteRequest other) {
    _$v = other as _$InviteRequest;
  }

  @override
  void update(void Function(InviteRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InviteRequest build() => _build();

  _$InviteRequest _build() {
    final _$result = _$v ??
        _$InviteRequest._(
          email: email,
          method: method,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
