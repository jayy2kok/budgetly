// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_family_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateFamilyRequest extends CreateFamilyRequest {
  @override
  final String name;
  @override
  final String? avatarInitial;
  @override
  final String? defaultCurrency;
  @override
  final double? monthlyBudgetLimit;

  factory _$CreateFamilyRequest(
          [void Function(CreateFamilyRequestBuilder)? updates]) =>
      (CreateFamilyRequestBuilder()..update(updates))._build();

  _$CreateFamilyRequest._(
      {required this.name,
      this.avatarInitial,
      this.defaultCurrency,
      this.monthlyBudgetLimit})
      : super._();
  @override
  CreateFamilyRequest rebuild(
          void Function(CreateFamilyRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CreateFamilyRequestBuilder toBuilder() =>
      CreateFamilyRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateFamilyRequest &&
        name == other.name &&
        avatarInitial == other.avatarInitial &&
        defaultCurrency == other.defaultCurrency &&
        monthlyBudgetLimit == other.monthlyBudgetLimit;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, avatarInitial.hashCode);
    _$hash = $jc(_$hash, defaultCurrency.hashCode);
    _$hash = $jc(_$hash, monthlyBudgetLimit.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateFamilyRequest')
          ..add('name', name)
          ..add('avatarInitial', avatarInitial)
          ..add('defaultCurrency', defaultCurrency)
          ..add('monthlyBudgetLimit', monthlyBudgetLimit))
        .toString();
  }
}

class CreateFamilyRequestBuilder
    implements Builder<CreateFamilyRequest, CreateFamilyRequestBuilder> {
  _$CreateFamilyRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _avatarInitial;
  String? get avatarInitial => _$this._avatarInitial;
  set avatarInitial(String? avatarInitial) =>
      _$this._avatarInitial = avatarInitial;

  String? _defaultCurrency;
  String? get defaultCurrency => _$this._defaultCurrency;
  set defaultCurrency(String? defaultCurrency) =>
      _$this._defaultCurrency = defaultCurrency;

  double? _monthlyBudgetLimit;
  double? get monthlyBudgetLimit => _$this._monthlyBudgetLimit;
  set monthlyBudgetLimit(double? monthlyBudgetLimit) =>
      _$this._monthlyBudgetLimit = monthlyBudgetLimit;

  CreateFamilyRequestBuilder() {
    CreateFamilyRequest._defaults(this);
  }

  CreateFamilyRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _avatarInitial = $v.avatarInitial;
      _defaultCurrency = $v.defaultCurrency;
      _monthlyBudgetLimit = $v.monthlyBudgetLimit;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateFamilyRequest other) {
    _$v = other as _$CreateFamilyRequest;
  }

  @override
  void update(void Function(CreateFamilyRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateFamilyRequest build() => _build();

  _$CreateFamilyRequest _build() {
    final _$result = _$v ??
        _$CreateFamilyRequest._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'CreateFamilyRequest', 'name'),
          avatarInitial: avatarInitial,
          defaultCurrency: defaultCurrency,
          monthlyBudgetLimit: monthlyBudgetLimit,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
