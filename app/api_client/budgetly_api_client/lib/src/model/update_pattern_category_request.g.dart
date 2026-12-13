// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_pattern_category_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdatePatternCategoryRequest extends UpdatePatternCategoryRequest {
  @override
  final String? categoryName;

  factory _$UpdatePatternCategoryRequest(
          [void Function(UpdatePatternCategoryRequestBuilder)? updates]) =>
      (UpdatePatternCategoryRequestBuilder()..update(updates))._build();

  _$UpdatePatternCategoryRequest._({this.categoryName}) : super._();
  @override
  UpdatePatternCategoryRequest rebuild(
          void Function(UpdatePatternCategoryRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UpdatePatternCategoryRequestBuilder toBuilder() =>
      UpdatePatternCategoryRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdatePatternCategoryRequest &&
        categoryName == other.categoryName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categoryName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdatePatternCategoryRequest')
          ..add('categoryName', categoryName))
        .toString();
  }
}

class UpdatePatternCategoryRequestBuilder
    implements
        Builder<UpdatePatternCategoryRequest,
            UpdatePatternCategoryRequestBuilder> {
  _$UpdatePatternCategoryRequest? _$v;

  String? _categoryName;
  String? get categoryName => _$this._categoryName;
  set categoryName(String? categoryName) => _$this._categoryName = categoryName;

  UpdatePatternCategoryRequestBuilder() {
    UpdatePatternCategoryRequest._defaults(this);
  }

  UpdatePatternCategoryRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categoryName = $v.categoryName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdatePatternCategoryRequest other) {
    _$v = other as _$UpdatePatternCategoryRequest;
  }

  @override
  void update(void Function(UpdatePatternCategoryRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdatePatternCategoryRequest build() => _build();

  _$UpdatePatternCategoryRequest _build() {
    final _$result = _$v ??
        _$UpdatePatternCategoryRequest._(
          categoryName: categoryName,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
