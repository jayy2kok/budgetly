// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sms_pattern.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SmsPattern extends SmsPattern {
  @override
  final String? id;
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
  final int? usageCount;
  @override
  final String? categoryName;
  @override
  final PatternScope? scope;
  @override
  final String? ownerFamilyGroupId;
  @override
  final String? createdByUserId;
  @override
  final PatternSource? source_;
  @override
  final bool? active;
  @override
  final bool? hiddenForFamily;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  factory _$SmsPattern([void Function(SmsPatternBuilder)? updates]) =>
      (SmsPatternBuilder()..update(updates))._build();

  _$SmsPattern._(
      {this.id,
      this.sender,
      this.template,
      this.extractionMap,
      this.fixedValues,
      this.sampleMessage,
      this.usageCount,
      this.categoryName,
      this.scope,
      this.ownerFamilyGroupId,
      this.createdByUserId,
      this.source_,
      this.active,
      this.hiddenForFamily,
      this.createdAt,
      this.updatedAt})
      : super._();
  @override
  SmsPattern rebuild(void Function(SmsPatternBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SmsPatternBuilder toBuilder() => SmsPatternBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SmsPattern &&
        id == other.id &&
        sender == other.sender &&
        template == other.template &&
        extractionMap == other.extractionMap &&
        fixedValues == other.fixedValues &&
        sampleMessage == other.sampleMessage &&
        usageCount == other.usageCount &&
        categoryName == other.categoryName &&
        scope == other.scope &&
        ownerFamilyGroupId == other.ownerFamilyGroupId &&
        createdByUserId == other.createdByUserId &&
        source_ == other.source_ &&
        active == other.active &&
        hiddenForFamily == other.hiddenForFamily &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, sender.hashCode);
    _$hash = $jc(_$hash, template.hashCode);
    _$hash = $jc(_$hash, extractionMap.hashCode);
    _$hash = $jc(_$hash, fixedValues.hashCode);
    _$hash = $jc(_$hash, sampleMessage.hashCode);
    _$hash = $jc(_$hash, usageCount.hashCode);
    _$hash = $jc(_$hash, categoryName.hashCode);
    _$hash = $jc(_$hash, scope.hashCode);
    _$hash = $jc(_$hash, ownerFamilyGroupId.hashCode);
    _$hash = $jc(_$hash, createdByUserId.hashCode);
    _$hash = $jc(_$hash, source_.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, hiddenForFamily.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SmsPattern')
          ..add('id', id)
          ..add('sender', sender)
          ..add('template', template)
          ..add('extractionMap', extractionMap)
          ..add('fixedValues', fixedValues)
          ..add('sampleMessage', sampleMessage)
          ..add('usageCount', usageCount)
          ..add('categoryName', categoryName)
          ..add('scope', scope)
          ..add('ownerFamilyGroupId', ownerFamilyGroupId)
          ..add('createdByUserId', createdByUserId)
          ..add('source_', source_)
          ..add('active', active)
          ..add('hiddenForFamily', hiddenForFamily)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class SmsPatternBuilder implements Builder<SmsPattern, SmsPatternBuilder> {
  _$SmsPattern? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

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

  int? _usageCount;
  int? get usageCount => _$this._usageCount;
  set usageCount(int? usageCount) => _$this._usageCount = usageCount;

  String? _categoryName;
  String? get categoryName => _$this._categoryName;
  set categoryName(String? categoryName) => _$this._categoryName = categoryName;

  PatternScope? _scope;
  PatternScope? get scope => _$this._scope;
  set scope(PatternScope? scope) => _$this._scope = scope;

  String? _ownerFamilyGroupId;
  String? get ownerFamilyGroupId => _$this._ownerFamilyGroupId;
  set ownerFamilyGroupId(String? ownerFamilyGroupId) =>
      _$this._ownerFamilyGroupId = ownerFamilyGroupId;

  String? _createdByUserId;
  String? get createdByUserId => _$this._createdByUserId;
  set createdByUserId(String? createdByUserId) =>
      _$this._createdByUserId = createdByUserId;

  PatternSource? _source_;
  PatternSource? get source_ => _$this._source_;
  set source_(PatternSource? source_) => _$this._source_ = source_;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  bool? _hiddenForFamily;
  bool? get hiddenForFamily => _$this._hiddenForFamily;
  set hiddenForFamily(bool? hiddenForFamily) =>
      _$this._hiddenForFamily = hiddenForFamily;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  SmsPatternBuilder() {
    SmsPattern._defaults(this);
  }

  SmsPatternBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _sender = $v.sender;
      _template = $v.template;
      _extractionMap = $v.extractionMap?.toBuilder();
      _fixedValues = $v.fixedValues?.toBuilder();
      _sampleMessage = $v.sampleMessage;
      _usageCount = $v.usageCount;
      _categoryName = $v.categoryName;
      _scope = $v.scope;
      _ownerFamilyGroupId = $v.ownerFamilyGroupId;
      _createdByUserId = $v.createdByUserId;
      _source_ = $v.source_;
      _active = $v.active;
      _hiddenForFamily = $v.hiddenForFamily;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SmsPattern other) {
    _$v = other as _$SmsPattern;
  }

  @override
  void update(void Function(SmsPatternBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SmsPattern build() => _build();

  _$SmsPattern _build() {
    _$SmsPattern _$result;
    try {
      _$result = _$v ??
          _$SmsPattern._(
            id: id,
            sender: sender,
            template: template,
            extractionMap: _extractionMap?.build(),
            fixedValues: _fixedValues?.build(),
            sampleMessage: sampleMessage,
            usageCount: usageCount,
            categoryName: categoryName,
            scope: scope,
            ownerFamilyGroupId: ownerFamilyGroupId,
            createdByUserId: createdByUserId,
            source_: source_,
            active: active,
            hiddenForFamily: hiddenForFamily,
            createdAt: createdAt,
            updatedAt: updatedAt,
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
            r'SmsPattern', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
