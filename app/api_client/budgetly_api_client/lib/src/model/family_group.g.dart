// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'family_group.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FamilyGroup extends FamilyGroup {
  @override
  final String? id;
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
  @override
  final String? createdByUserId;
  @override
  final DateTime? createdAt;

  factory _$FamilyGroup([void Function(FamilyGroupBuilder)? updates]) =>
      (FamilyGroupBuilder()..update(updates))._build();

  _$FamilyGroup._(
      {this.id,
      this.name,
      this.avatarInitial,
      this.defaultCurrency,
      this.regionFormat,
      this.expenseAlertsEnabled,
      this.monthlyBudgetLimit,
      this.createdByUserId,
      this.createdAt})
      : super._();
  @override
  FamilyGroup rebuild(void Function(FamilyGroupBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FamilyGroupBuilder toBuilder() => FamilyGroupBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FamilyGroup &&
        id == other.id &&
        name == other.name &&
        avatarInitial == other.avatarInitial &&
        defaultCurrency == other.defaultCurrency &&
        regionFormat == other.regionFormat &&
        expenseAlertsEnabled == other.expenseAlertsEnabled &&
        monthlyBudgetLimit == other.monthlyBudgetLimit &&
        createdByUserId == other.createdByUserId &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, avatarInitial.hashCode);
    _$hash = $jc(_$hash, defaultCurrency.hashCode);
    _$hash = $jc(_$hash, regionFormat.hashCode);
    _$hash = $jc(_$hash, expenseAlertsEnabled.hashCode);
    _$hash = $jc(_$hash, monthlyBudgetLimit.hashCode);
    _$hash = $jc(_$hash, createdByUserId.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FamilyGroup')
          ..add('id', id)
          ..add('name', name)
          ..add('avatarInitial', avatarInitial)
          ..add('defaultCurrency', defaultCurrency)
          ..add('regionFormat', regionFormat)
          ..add('expenseAlertsEnabled', expenseAlertsEnabled)
          ..add('monthlyBudgetLimit', monthlyBudgetLimit)
          ..add('createdByUserId', createdByUserId)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class FamilyGroupBuilder implements Builder<FamilyGroup, FamilyGroupBuilder> {
  _$FamilyGroup? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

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

  String? _createdByUserId;
  String? get createdByUserId => _$this._createdByUserId;
  set createdByUserId(String? createdByUserId) =>
      _$this._createdByUserId = createdByUserId;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  FamilyGroupBuilder() {
    FamilyGroup._defaults(this);
  }

  FamilyGroupBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _avatarInitial = $v.avatarInitial;
      _defaultCurrency = $v.defaultCurrency;
      _regionFormat = $v.regionFormat;
      _expenseAlertsEnabled = $v.expenseAlertsEnabled;
      _monthlyBudgetLimit = $v.monthlyBudgetLimit;
      _createdByUserId = $v.createdByUserId;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FamilyGroup other) {
    _$v = other as _$FamilyGroup;
  }

  @override
  void update(void Function(FamilyGroupBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FamilyGroup build() => _build();

  _$FamilyGroup _build() {
    final _$result = _$v ??
        _$FamilyGroup._(
          id: id,
          name: name,
          avatarInitial: avatarInitial,
          defaultCurrency: defaultCurrency,
          regionFormat: regionFormat,
          expenseAlertsEnabled: expenseAlertsEnabled,
          monthlyBudgetLimit: monthlyBudgetLimit,
          createdByUserId: createdByUserId,
          createdAt: createdAt,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
