// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_summary.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetSummary extends BudgetSummary {
  @override
  final String? month;
  @override
  final double? overallLimit;
  @override
  final double? overallSpent;
  @override
  final BuiltList<CategoryBudgetBreakdown>? categoryBreakdowns;

  factory _$BudgetSummary([void Function(BudgetSummaryBuilder)? updates]) =>
      (BudgetSummaryBuilder()..update(updates))._build();

  _$BudgetSummary._(
      {this.month,
      this.overallLimit,
      this.overallSpent,
      this.categoryBreakdowns})
      : super._();
  @override
  BudgetSummary rebuild(void Function(BudgetSummaryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetSummaryBuilder toBuilder() => BudgetSummaryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetSummary &&
        month == other.month &&
        overallLimit == other.overallLimit &&
        overallSpent == other.overallSpent &&
        categoryBreakdowns == other.categoryBreakdowns;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, month.hashCode);
    _$hash = $jc(_$hash, overallLimit.hashCode);
    _$hash = $jc(_$hash, overallSpent.hashCode);
    _$hash = $jc(_$hash, categoryBreakdowns.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetSummary')
          ..add('month', month)
          ..add('overallLimit', overallLimit)
          ..add('overallSpent', overallSpent)
          ..add('categoryBreakdowns', categoryBreakdowns))
        .toString();
  }
}

class BudgetSummaryBuilder
    implements Builder<BudgetSummary, BudgetSummaryBuilder> {
  _$BudgetSummary? _$v;

  String? _month;
  String? get month => _$this._month;
  set month(String? month) => _$this._month = month;

  double? _overallLimit;
  double? get overallLimit => _$this._overallLimit;
  set overallLimit(double? overallLimit) => _$this._overallLimit = overallLimit;

  double? _overallSpent;
  double? get overallSpent => _$this._overallSpent;
  set overallSpent(double? overallSpent) => _$this._overallSpent = overallSpent;

  ListBuilder<CategoryBudgetBreakdown>? _categoryBreakdowns;
  ListBuilder<CategoryBudgetBreakdown> get categoryBreakdowns =>
      _$this._categoryBreakdowns ??= ListBuilder<CategoryBudgetBreakdown>();
  set categoryBreakdowns(
          ListBuilder<CategoryBudgetBreakdown>? categoryBreakdowns) =>
      _$this._categoryBreakdowns = categoryBreakdowns;

  BudgetSummaryBuilder() {
    BudgetSummary._defaults(this);
  }

  BudgetSummaryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _month = $v.month;
      _overallLimit = $v.overallLimit;
      _overallSpent = $v.overallSpent;
      _categoryBreakdowns = $v.categoryBreakdowns?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetSummary other) {
    _$v = other as _$BudgetSummary;
  }

  @override
  void update(void Function(BudgetSummaryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetSummary build() => _build();

  _$BudgetSummary _build() {
    _$BudgetSummary _$result;
    try {
      _$result = _$v ??
          _$BudgetSummary._(
            month: month,
            overallLimit: overallLimit,
            overallSpent: overallSpent,
            categoryBreakdowns: _categoryBreakdowns?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'categoryBreakdowns';
        _categoryBreakdowns?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BudgetSummary', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
