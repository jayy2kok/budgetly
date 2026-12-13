// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_budget_breakdown.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CategoryBudgetBreakdown extends CategoryBudgetBreakdown {
  @override
  final Category? category;
  @override
  final double? budgetLimit;
  @override
  final double? spent;
  @override
  final bool? isOverBudget;

  factory _$CategoryBudgetBreakdown(
          [void Function(CategoryBudgetBreakdownBuilder)? updates]) =>
      (CategoryBudgetBreakdownBuilder()..update(updates))._build();

  _$CategoryBudgetBreakdown._(
      {this.category, this.budgetLimit, this.spent, this.isOverBudget})
      : super._();
  @override
  CategoryBudgetBreakdown rebuild(
          void Function(CategoryBudgetBreakdownBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoryBudgetBreakdownBuilder toBuilder() =>
      CategoryBudgetBreakdownBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoryBudgetBreakdown &&
        category == other.category &&
        budgetLimit == other.budgetLimit &&
        spent == other.spent &&
        isOverBudget == other.isOverBudget;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, budgetLimit.hashCode);
    _$hash = $jc(_$hash, spent.hashCode);
    _$hash = $jc(_$hash, isOverBudget.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CategoryBudgetBreakdown')
          ..add('category', category)
          ..add('budgetLimit', budgetLimit)
          ..add('spent', spent)
          ..add('isOverBudget', isOverBudget))
        .toString();
  }
}

class CategoryBudgetBreakdownBuilder
    implements
        Builder<CategoryBudgetBreakdown, CategoryBudgetBreakdownBuilder> {
  _$CategoryBudgetBreakdown? _$v;

  CategoryBuilder? _category;
  CategoryBuilder get category => _$this._category ??= CategoryBuilder();
  set category(CategoryBuilder? category) => _$this._category = category;

  double? _budgetLimit;
  double? get budgetLimit => _$this._budgetLimit;
  set budgetLimit(double? budgetLimit) => _$this._budgetLimit = budgetLimit;

  double? _spent;
  double? get spent => _$this._spent;
  set spent(double? spent) => _$this._spent = spent;

  bool? _isOverBudget;
  bool? get isOverBudget => _$this._isOverBudget;
  set isOverBudget(bool? isOverBudget) => _$this._isOverBudget = isOverBudget;

  CategoryBudgetBreakdownBuilder() {
    CategoryBudgetBreakdown._defaults(this);
  }

  CategoryBudgetBreakdownBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _category = $v.category?.toBuilder();
      _budgetLimit = $v.budgetLimit;
      _spent = $v.spent;
      _isOverBudget = $v.isOverBudget;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoryBudgetBreakdown other) {
    _$v = other as _$CategoryBudgetBreakdown;
  }

  @override
  void update(void Function(CategoryBudgetBreakdownBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoryBudgetBreakdown build() => _build();

  _$CategoryBudgetBreakdown _build() {
    _$CategoryBudgetBreakdown _$result;
    try {
      _$result = _$v ??
          _$CategoryBudgetBreakdown._(
            category: _category?.build(),
            budgetLimit: budgetLimit,
            spent: spent,
            isOverBudget: isOverBudget,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'category';
        _category?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CategoryBudgetBreakdown', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
