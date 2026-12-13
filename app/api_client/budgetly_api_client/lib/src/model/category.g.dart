// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Category extends Category {
  @override
  final String? id;
  @override
  final String? familyGroupId;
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

  factory _$Category([void Function(CategoryBuilder)? updates]) =>
      (CategoryBuilder()..update(updates))._build();

  _$Category._(
      {this.id,
      this.familyGroupId,
      this.name,
      this.icon,
      this.budgetLimit,
      this.color,
      this.sortOrder})
      : super._();
  @override
  Category rebuild(void Function(CategoryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoryBuilder toBuilder() => CategoryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Category &&
        id == other.id &&
        familyGroupId == other.familyGroupId &&
        name == other.name &&
        icon == other.icon &&
        budgetLimit == other.budgetLimit &&
        color == other.color &&
        sortOrder == other.sortOrder;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, familyGroupId.hashCode);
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
    return (newBuiltValueToStringHelper(r'Category')
          ..add('id', id)
          ..add('familyGroupId', familyGroupId)
          ..add('name', name)
          ..add('icon', icon)
          ..add('budgetLimit', budgetLimit)
          ..add('color', color)
          ..add('sortOrder', sortOrder))
        .toString();
  }
}

class CategoryBuilder implements Builder<Category, CategoryBuilder> {
  _$Category? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _familyGroupId;
  String? get familyGroupId => _$this._familyGroupId;
  set familyGroupId(String? familyGroupId) =>
      _$this._familyGroupId = familyGroupId;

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

  CategoryBuilder() {
    Category._defaults(this);
  }

  CategoryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _familyGroupId = $v.familyGroupId;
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
  void replace(Category other) {
    _$v = other as _$Category;
  }

  @override
  void update(void Function(CategoryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Category build() => _build();

  _$Category _build() {
    final _$result = _$v ??
        _$Category._(
          id: id,
          familyGroupId: familyGroupId,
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
