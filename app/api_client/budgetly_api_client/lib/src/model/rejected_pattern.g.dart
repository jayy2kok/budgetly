// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rejected_pattern.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RejectedPattern extends RejectedPattern {
  @override
  final String? id;
  @override
  final String? patternId;
  @override
  final String? template;
  @override
  final String? sampleMessage;
  @override
  final BuiltList<String>? reportedByUserIds;
  @override
  final int? reportCount;
  @override
  final DateTime? rejectedAt;

  factory _$RejectedPattern([void Function(RejectedPatternBuilder)? updates]) =>
      (RejectedPatternBuilder()..update(updates))._build();

  _$RejectedPattern._(
      {this.id,
      this.patternId,
      this.template,
      this.sampleMessage,
      this.reportedByUserIds,
      this.reportCount,
      this.rejectedAt})
      : super._();
  @override
  RejectedPattern rebuild(void Function(RejectedPatternBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RejectedPatternBuilder toBuilder() => RejectedPatternBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RejectedPattern &&
        id == other.id &&
        patternId == other.patternId &&
        template == other.template &&
        sampleMessage == other.sampleMessage &&
        reportedByUserIds == other.reportedByUserIds &&
        reportCount == other.reportCount &&
        rejectedAt == other.rejectedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, patternId.hashCode);
    _$hash = $jc(_$hash, template.hashCode);
    _$hash = $jc(_$hash, sampleMessage.hashCode);
    _$hash = $jc(_$hash, reportedByUserIds.hashCode);
    _$hash = $jc(_$hash, reportCount.hashCode);
    _$hash = $jc(_$hash, rejectedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RejectedPattern')
          ..add('id', id)
          ..add('patternId', patternId)
          ..add('template', template)
          ..add('sampleMessage', sampleMessage)
          ..add('reportedByUserIds', reportedByUserIds)
          ..add('reportCount', reportCount)
          ..add('rejectedAt', rejectedAt))
        .toString();
  }
}

class RejectedPatternBuilder
    implements Builder<RejectedPattern, RejectedPatternBuilder> {
  _$RejectedPattern? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _patternId;
  String? get patternId => _$this._patternId;
  set patternId(String? patternId) => _$this._patternId = patternId;

  String? _template;
  String? get template => _$this._template;
  set template(String? template) => _$this._template = template;

  String? _sampleMessage;
  String? get sampleMessage => _$this._sampleMessage;
  set sampleMessage(String? sampleMessage) =>
      _$this._sampleMessage = sampleMessage;

  ListBuilder<String>? _reportedByUserIds;
  ListBuilder<String> get reportedByUserIds =>
      _$this._reportedByUserIds ??= ListBuilder<String>();
  set reportedByUserIds(ListBuilder<String>? reportedByUserIds) =>
      _$this._reportedByUserIds = reportedByUserIds;

  int? _reportCount;
  int? get reportCount => _$this._reportCount;
  set reportCount(int? reportCount) => _$this._reportCount = reportCount;

  DateTime? _rejectedAt;
  DateTime? get rejectedAt => _$this._rejectedAt;
  set rejectedAt(DateTime? rejectedAt) => _$this._rejectedAt = rejectedAt;

  RejectedPatternBuilder() {
    RejectedPattern._defaults(this);
  }

  RejectedPatternBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _patternId = $v.patternId;
      _template = $v.template;
      _sampleMessage = $v.sampleMessage;
      _reportedByUserIds = $v.reportedByUserIds?.toBuilder();
      _reportCount = $v.reportCount;
      _rejectedAt = $v.rejectedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RejectedPattern other) {
    _$v = other as _$RejectedPattern;
  }

  @override
  void update(void Function(RejectedPatternBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RejectedPattern build() => _build();

  _$RejectedPattern _build() {
    _$RejectedPattern _$result;
    try {
      _$result = _$v ??
          _$RejectedPattern._(
            id: id,
            patternId: patternId,
            template: template,
            sampleMessage: sampleMessage,
            reportedByUserIds: _reportedByUserIds?.build(),
            reportCount: reportCount,
            rejectedAt: rejectedAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'reportedByUserIds';
        _reportedByUserIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RejectedPattern', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
