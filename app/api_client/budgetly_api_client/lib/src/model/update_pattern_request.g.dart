// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_pattern_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdatePatternRequest extends UpdatePatternRequest {
  @override
  final String? sender;
  @override
  final String? template;
  @override
  final ExtractionMap? extractionMap;
  @override
  final BuiltMap<String, String>? fixedValues;
  @override
  final String? sampleMessage;
  @override
  final String? categoryName;

  factory _$UpdatePatternRequest(
          [void Function(UpdatePatternRequestBuilder)? updates]) =>
      (UpdatePatternRequestBuilder()..update(updates))._build();

  _$UpdatePatternRequest._(
      {this.sender,
      this.template,
      this.extractionMap,
      this.fixedValues,
      this.sampleMessage,
      this.categoryName})
      : super._();
  @override
  UpdatePatternRequest rebuild(
          void Function(UpdatePatternRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UpdatePatternRequestBuilder toBuilder() =>
      UpdatePatternRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdatePatternRequest &&
        sender == other.sender &&
        template == other.template &&
        extractionMap == other.extractionMap &&
        fixedValues == other.fixedValues &&
        sampleMessage == other.sampleMessage &&
        categoryName == other.categoryName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sender.hashCode);
    _$hash = $jc(_$hash, template.hashCode);
    _$hash = $jc(_$hash, extractionMap.hashCode);
    _$hash = $jc(_$hash, fixedValues.hashCode);
    _$hash = $jc(_$hash, sampleMessage.hashCode);
    _$hash = $jc(_$hash, categoryName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdatePatternRequest')
          ..add('sender', sender)
          ..add('template', template)
          ..add('extractionMap', extractionMap)
          ..add('fixedValues', fixedValues)
          ..add('sampleMessage', sampleMessage)
          ..add('categoryName', categoryName))
        .toString();
  }
}

class UpdatePatternRequestBuilder
    implements Builder<UpdatePatternRequest, UpdatePatternRequestBuilder> {
  _$UpdatePatternRequest? _$v;

  String? _sender;
  String? get sender => _$this._sender;
  set sender(String? sender) => _$this._sender = sender;

  String? _template;
  String? get template => _$this._template;
  set template(String? template) => _$this._template = template;

  ExtractionMapBuilder? _extractionMap;
  ExtractionMapBuilder get extractionMap =>
      _$this._extractionMap ??= ExtractionMapBuilder();
  set extractionMap(ExtractionMapBuilder? extractionMap) =>
      _$this._extractionMap = extractionMap;

  MapBuilder<String, String>? _fixedValues;
  MapBuilder<String, String> get fixedValues =>
      _$this._fixedValues ??= MapBuilder<String, String>();
  set fixedValues(MapBuilder<String, String>? fixedValues) =>
      _$this._fixedValues = fixedValues;

  String? _sampleMessage;
  String? get sampleMessage => _$this._sampleMessage;
  set sampleMessage(String? sampleMessage) =>
      _$this._sampleMessage = sampleMessage;

  String? _categoryName;
  String? get categoryName => _$this._categoryName;
  set categoryName(String? categoryName) => _$this._categoryName = categoryName;

  UpdatePatternRequestBuilder() {
    UpdatePatternRequest._defaults(this);
  }

  UpdatePatternRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sender = $v.sender;
      _template = $v.template;
      _extractionMap = $v.extractionMap?.toBuilder();
      _fixedValues = $v.fixedValues?.toBuilder();
      _sampleMessage = $v.sampleMessage;
      _categoryName = $v.categoryName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdatePatternRequest other) {
    _$v = other as _$UpdatePatternRequest;
  }

  @override
  void update(void Function(UpdatePatternRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdatePatternRequest build() => _build();

  _$UpdatePatternRequest _build() {
    _$UpdatePatternRequest _$result;
    try {
      _$result = _$v ??
          _$UpdatePatternRequest._(
            sender: sender,
            template: template,
            extractionMap: _extractionMap?.build(),
            fixedValues: _fixedValues?.build(),
            sampleMessage: sampleMessage,
            categoryName: categoryName,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'extractionMap';
        _extractionMap?.build();
        _$failedField = 'fixedValues';
        _fixedValues?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'UpdatePatternRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
