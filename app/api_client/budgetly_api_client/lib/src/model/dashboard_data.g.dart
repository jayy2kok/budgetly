// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_data.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DashboardData extends DashboardData {
  @override
  final double? monthlyBudgetLimit;
  @override
  final double? totalSpent;
  @override
  final double? leftToSpend;
  @override
  final double? dailyAverage;
  @override
  final double? projectedSpend;
  @override
  final double? estimatedSavings;
  @override
  final BuiltList<Transaction>? recentTransactions;

  factory _$DashboardData([void Function(DashboardDataBuilder)? updates]) =>
      (DashboardDataBuilder()..update(updates))._build();

  _$DashboardData._(
      {this.monthlyBudgetLimit,
      this.totalSpent,
      this.leftToSpend,
      this.dailyAverage,
      this.projectedSpend,
      this.estimatedSavings,
      this.recentTransactions})
      : super._();
  @override
  DashboardData rebuild(void Function(DashboardDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DashboardDataBuilder toBuilder() => DashboardDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DashboardData &&
        monthlyBudgetLimit == other.monthlyBudgetLimit &&
        totalSpent == other.totalSpent &&
        leftToSpend == other.leftToSpend &&
        dailyAverage == other.dailyAverage &&
        projectedSpend == other.projectedSpend &&
        estimatedSavings == other.estimatedSavings &&
        recentTransactions == other.recentTransactions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, monthlyBudgetLimit.hashCode);
    _$hash = $jc(_$hash, totalSpent.hashCode);
    _$hash = $jc(_$hash, leftToSpend.hashCode);
    _$hash = $jc(_$hash, dailyAverage.hashCode);
    _$hash = $jc(_$hash, projectedSpend.hashCode);
    _$hash = $jc(_$hash, estimatedSavings.hashCode);
    _$hash = $jc(_$hash, recentTransactions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DashboardData')
          ..add('monthlyBudgetLimit', monthlyBudgetLimit)
          ..add('totalSpent', totalSpent)
          ..add('leftToSpend', leftToSpend)
          ..add('dailyAverage', dailyAverage)
          ..add('projectedSpend', projectedSpend)
          ..add('estimatedSavings', estimatedSavings)
          ..add('recentTransactions', recentTransactions))
        .toString();
  }
}

class DashboardDataBuilder
    implements Builder<DashboardData, DashboardDataBuilder> {
  _$DashboardData? _$v;

  double? _monthlyBudgetLimit;
  double? get monthlyBudgetLimit => _$this._monthlyBudgetLimit;
  set monthlyBudgetLimit(double? monthlyBudgetLimit) =>
      _$this._monthlyBudgetLimit = monthlyBudgetLimit;

  double? _totalSpent;
  double? get totalSpent => _$this._totalSpent;
  set totalSpent(double? totalSpent) => _$this._totalSpent = totalSpent;

  double? _leftToSpend;
  double? get leftToSpend => _$this._leftToSpend;
  set leftToSpend(double? leftToSpend) => _$this._leftToSpend = leftToSpend;

  double? _dailyAverage;
  double? get dailyAverage => _$this._dailyAverage;
  set dailyAverage(double? dailyAverage) => _$this._dailyAverage = dailyAverage;

  double? _projectedSpend;
  double? get projectedSpend => _$this._projectedSpend;
  set projectedSpend(double? projectedSpend) =>
      _$this._projectedSpend = projectedSpend;

  double? _estimatedSavings;
  double? get estimatedSavings => _$this._estimatedSavings;
  set estimatedSavings(double? estimatedSavings) =>
      _$this._estimatedSavings = estimatedSavings;

  ListBuilder<Transaction>? _recentTransactions;
  ListBuilder<Transaction> get recentTransactions =>
      _$this._recentTransactions ??= ListBuilder<Transaction>();
  set recentTransactions(ListBuilder<Transaction>? recentTransactions) =>
      _$this._recentTransactions = recentTransactions;

  DashboardDataBuilder() {
    DashboardData._defaults(this);
  }

  DashboardDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _monthlyBudgetLimit = $v.monthlyBudgetLimit;
      _totalSpent = $v.totalSpent;
      _leftToSpend = $v.leftToSpend;
      _dailyAverage = $v.dailyAverage;
      _projectedSpend = $v.projectedSpend;
      _estimatedSavings = $v.estimatedSavings;
      _recentTransactions = $v.recentTransactions?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DashboardData other) {
    _$v = other as _$DashboardData;
  }

  @override
  void update(void Function(DashboardDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DashboardData build() => _build();

  _$DashboardData _build() {
    _$DashboardData _$result;
    try {
      _$result = _$v ??
          _$DashboardData._(
            monthlyBudgetLimit: monthlyBudgetLimit,
            totalSpent: totalSpent,
            leftToSpend: leftToSpend,
            dailyAverage: dailyAverage,
            projectedSpend: projectedSpend,
            estimatedSavings: estimatedSavings,
            recentTransactions: _recentTransactions?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'recentTransactions';
        _recentTransactions?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'DashboardData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
