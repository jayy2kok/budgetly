// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_budget_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateBudgetRequest extends UpdateBudgetRequest {
  @override
  final double monthlyBudgetLimit;

  factory _$UpdateBudgetRequest(
          [void Function(UpdateBudgetRequestBuilder)? updates]) =>
      (UpdateBudgetRequestBuilder()..update(updates))._build();

  _$UpdateBudgetRequest._({required this.monthlyBudgetLimit}) : super._();
  @override
  UpdateBudgetRequest rebuild(
          void Function(UpdateBudgetRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UpdateBudgetRequestBuilder toBuilder() =>
      UpdateBudgetRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateBudgetRequest &&
        monthlyBudgetLimit == other.monthlyBudgetLimit;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, monthlyBudgetLimit.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdateBudgetRequest')
          ..add('monthlyBudgetLimit', monthlyBudgetLimit))
        .toString();
  }
}

class UpdateBudgetRequestBuilder
    implements Builder<UpdateBudgetRequest, UpdateBudgetRequestBuilder> {
  _$UpdateBudgetRequest? _$v;

  double? _monthlyBudgetLimit;
  double? get monthlyBudgetLimit => _$this._monthlyBudgetLimit;
  set monthlyBudgetLimit(double? monthlyBudgetLimit) =>
      _$this._monthlyBudgetLimit = monthlyBudgetLimit;

  UpdateBudgetRequestBuilder() {
    UpdateBudgetRequest._defaults(this);
  }

  UpdateBudgetRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _monthlyBudgetLimit = $v.monthlyBudgetLimit;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateBudgetRequest other) {
    _$v = other as _$UpdateBudgetRequest;
  }

  @override
  void update(void Function(UpdateBudgetRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateBudgetRequest build() => _build();

  _$UpdateBudgetRequest _build() {
    final _$result = _$v ??
        _$UpdateBudgetRequest._(
          monthlyBudgetLimit: BuiltValueNullFieldError.checkNotNull(
              monthlyBudgetLimit, r'UpdateBudgetRequest', 'monthlyBudgetLimit'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
