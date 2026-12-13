// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_pattern_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreatePatternRequest extends CreatePatternRequest {
  @override
  final String sender;
  @override
  final String template;
  @override
  final ExtractionMap? extractionMap;
  @override
  final BuiltMap<String, String>? fixedValues;
  @override
  final String sampleMessage;
  @override
  final String? categoryName;

  factory _$CreatePatternRequest(
          [void Function(CreatePatternRequestBuilder)? updates]) =>
      (CreatePatternRequestBuilder()..update(updates))._build();

  _$CreatePatternRequest._(
      {required this.sender,
      required this.template,
      this.extractionMap,
      this.fixedValues,
      required this.sampleMessage,
      this.categoryName})
      : super._();
  @override
  CreatePatternRequest rebuild(
          void Function(CreatePatternRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CreatePatternRequestBuilder toBuilder() =>
      CreatePatternRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreatePatternRequest &&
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
    return (newBuiltValueToStringHelper(r'CreatePatternRequest')
          ..add('sender', sender)
          ..add('template', template)
          ..add('extractionMap', extractionMap)
          ..add('fixedValues', fixedValues)
          ..add('sampleMessage', sampleMessage)
          ..add('categoryName', categoryName))
        .toString();
  }
}

class CreatePatternRequestBuilder
    implements Builder<CreatePatternRequest, CreatePatternRequestBuilder> {
  _$CreatePatternRequest? _$v;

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

  CreatePatternRequestBuilder() {
    CreatePatternRequest._defaults(this);
  }

  CreatePatternRequestBuilder get _$this {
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
  void replace(CreatePatternRequest other) {
    _$v = other as _$CreatePatternRequest;
  }

  @override
  void update(void Function(CreatePatternRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreatePatternRequest build() => _build();

  _$CreatePatternRequest _build() {
    _$CreatePatternRequest _$result;
    try {
      _$result = _$v ??
          _$CreatePatternRequest._(
            sender: BuiltValueNullFieldError.checkNotNull(
                sender, r'CreatePatternRequest', 'sender'),
            template: BuiltValueNullFieldError.checkNotNull(
                template, r'CreatePatternRequest', 'template'),
            extractionMap: _extractionMap?.build(),
            fixedValues: _fixedValues?.build(),
            sampleMessage: BuiltValueNullFieldError.checkNotNull(
                sampleMessage, r'CreatePatternRequest', 'sampleMessage'),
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
            r'CreatePatternRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
