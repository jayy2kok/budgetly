// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_category_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateCategoryRequest extends CreateCategoryRequest {
  @override
  final String name;
  @override
  final String icon;
  @override
  final double? budgetLimit;
  @override
  final String? color;
  @override
  final int? sortOrder;

  factory _$CreateCategoryRequest(
          [void Function(CreateCategoryRequestBuilder)? updates]) =>
      (CreateCategoryRequestBuilder()..update(updates))._build();

  _$CreateCategoryRequest._(
      {required this.name,
      required this.icon,
      this.budgetLimit,
      this.color,
      this.sortOrder})
      : super._();
  @override
  CreateCategoryRequest rebuild(
          void Function(CreateCategoryRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CreateCategoryRequestBuilder toBuilder() =>
      CreateCategoryRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateCategoryRequest &&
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
    return (newBuiltValueToStringHelper(r'CreateCategoryRequest')
          ..add('name', name)
          ..add('icon', icon)
          ..add('budgetLimit', budgetLimit)
          ..add('color', color)
          ..add('sortOrder', sortOrder))
        .toString();
  }
}

class CreateCategoryRequestBuilder
    implements Builder<CreateCategoryRequest, CreateCategoryRequestBuilder> {
  _$CreateCategoryRequest? _$v;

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

  CreateCategoryRequestBuilder() {
    CreateCategoryRequest._defaults(this);
  }

  CreateCategoryRequestBuilder get _$this {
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
  void replace(CreateCategoryRequest other) {
    _$v = other as _$CreateCategoryRequest;
  }

  @override
  void update(void Function(CreateCategoryRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateCategoryRequest build() => _build();

  _$CreateCategoryRequest _build() {
    final _$result = _$v ??
        _$CreateCategoryRequest._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'CreateCategoryRequest', 'name'),
          icon: BuiltValueNullFieldError.checkNotNull(
              icon, r'CreateCategoryRequest', 'icon'),
          budgetLimit: budgetLimit,
          color: color,
          sortOrder: sortOrder,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
