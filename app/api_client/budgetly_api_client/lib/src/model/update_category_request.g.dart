// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_category_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateCategoryRequest extends UpdateCategoryRequest {
  @override
  final String? name;
  @override
  final String? icon;
  @override
  final double? budgetLimit;
  @override
  final String? color;
  @override
  final int? sortOrder;

  factory _$UpdateCategoryRequest(
          [void Function(UpdateCategoryRequestBuilder)? updates]) =>
      (UpdateCategoryRequestBuilder()..update(updates))._build();

  _$UpdateCategoryRequest._(
      {this.name, this.icon, this.budgetLimit, this.color, this.sortOrder})
      : super._();
  @override
  UpdateCategoryRequest rebuild(
          void Function(UpdateCategoryRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UpdateCategoryRequestBuilder toBuilder() =>
      UpdateCategoryRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateCategoryRequest &&
        name == other.name &&
        icon == other.icon &&
        budgetLimit == other.budgetLimit &&
        color == other.color &&
        sortOrder == other.sortOrder;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, budgetLimit.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jc(_$hash, sortOrder.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdateCategoryRequest')
          ..add('name', name)
          ..add('icon', icon)
          ..add('budgetLimit', budgetLimit)
          ..add('color', color)
          ..add('sortOrder', sortOrder))
        .toString();
  }
}

class UpdateCategoryRequestBuilder
    implements Builder<UpdateCategoryRequest, UpdateCategoryRequestBuilder> {
  _$UpdateCategoryRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  double? _budgetLimit;
  double? get budgetLimit => _$this._budgetLimit;
  set budgetLimit(double? budgetLimit) => _$this._budgetLimit = budgetLimit;

  String? _color;
  String? get color => _$this._color;
  set color(String? color) => _$this._color = color;

  int? _sortOrder;
  int? get sortOrder => _$this._sortOrder;
  set sortOrder(int? sortOrder) => _$this._sortOrder = sortOrder;

  UpdateCategoryRequestBuilder() {
    UpdateCategoryRequest._defaults(this);
  }

  UpdateCategoryRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _icon = $v.icon;
      _budgetLimit = $v.budgetLimit;
      _color = $v.color;
      _sortOrder = $v.sortOrder;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateCategoryRequest other) {
    _$v = other as _$UpdateCategoryRequest;
  }

  @override
  void update(void Function(UpdateCategoryRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateCategoryRequest build() => _build();

  _$UpdateCategoryRequest _build() {
    final _$result = _$v ??
        _$UpdateCategoryRequest._(
          name: name,
          icon: icon,
          budgetLimit: budgetLimit,
          color: color,
          sortOrder: sortOrder,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
