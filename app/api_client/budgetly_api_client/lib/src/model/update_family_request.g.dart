// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_family_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateFamilyRequest extends UpdateFamilyRequest {
  @override
  final String? name;
  @override
  final String? avatarInitial;
  @override
  final String? defaultCurrency;
  @override
  final String? regionFormat;
  @override
  final bool? expenseAlertsEnabled;
  @override
  final double? monthlyBudgetLimit;

  factory _$UpdateFamilyRequest(
          [void Function(UpdateFamilyRequestBuilder)? updates]) =>
      (UpdateFamilyRequestBuilder()..update(updates))._build();

  _$UpdateFamilyRequest._(
      {this.name,
      this.avatarInitial,
      this.defaultCurrency,
      this.regionFormat,
      this.expenseAlertsEnabled,
      this.monthlyBudgetLimit})
      : super._();
  @override
  UpdateFamilyRequest rebuild(
          void Function(UpdateFamilyRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UpdateFamilyRequestBuilder toBuilder() =>
      UpdateFamilyRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateFamilyRequest &&
        name == other.name &&
        avatarInitial == other.avatarInitial &&
        defaultCurrency == other.defaultCurrency &&
        regionFormat == other.regionFormat &&
        expenseAlertsEnabled == other.expenseAlertsEnabled &&
        monthlyBudgetLimit == other.monthlyBudgetLimit;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, avatarInitial.hashCode);
    _$hash = $jc(_$hash, defaultCurrency.hashCode);
    _$hash = $jc(_$hash, regionFormat.hashCode);
    _$hash = $jc(_$hash, expenseAlertsEnabled.hashCode);
    _$hash = $jc(_$hash, monthlyBudgetLimit.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdateFamilyRequest')
          ..add('name', name)
          ..add('avatarInitial', avatarInitial)
          ..add('defaultCurrency', defaultCurrency)
          ..add('regionFormat', regionFormat)
          ..add('expenseAlertsEnabled', expenseAlertsEnabled)
          ..add('monthlyBudgetLimit', monthlyBudgetLimit))
        .toString();
  }
}

class UpdateFamilyRequestBuilder
    implements Builder<UpdateFamilyRequest, UpdateFamilyRequestBuilder> {
  _$UpdateFamilyRequest? _$v;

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

  String? _regionFormat;
  String? get regionFormat => _$this._regionFormat;
  set regionFormat(String? regionFormat) => _$this._regionFormat = regionFormat;

  bool? _expenseAlertsEnabled;
  bool? get expenseAlertsEnabled => _$this._expenseAlertsEnabled;
  set expenseAlertsEnabled(bool? expenseAlertsEnabled) =>
      _$this._expenseAlertsEnabled = expenseAlertsEnabled;

  double? _monthlyBudgetLimit;
  double? get monthlyBudgetLimit => _$this._monthlyBudgetLimit;
  set monthlyBudgetLimit(double? monthlyBudgetLimit) =>
      _$this._monthlyBudgetLimit = monthlyBudgetLimit;

  UpdateFamilyRequestBuilder() {
    UpdateFamilyRequest._defaults(this);
  }

  UpdateFamilyRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _avatarInitial = $v.avatarInitial;
      _defaultCurrency = $v.defaultCurrency;
      _regionFormat = $v.regionFormat;
      _expenseAlertsEnabled = $v.expenseAlertsEnabled;
      _monthlyBudgetLimit = $v.monthlyBudgetLimit;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateFamilyRequest other) {
    _$v = other as _$UpdateFamilyRequest;
  }

  @override
  void update(void Function(UpdateFamilyRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateFamilyRequest build() => _build();

  _$UpdateFamilyRequest _build() {
    final _$result = _$v ??
        _$UpdateFamilyRequest._(
          name: name,
          avatarInitial: avatarInitial,
          defaultCurrency: defaultCurrency,
          regionFormat: regionFormat,
          expenseAlertsEnabled: expenseAlertsEnabled,
          monthlyBudgetLimit: monthlyBudgetLimit,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
