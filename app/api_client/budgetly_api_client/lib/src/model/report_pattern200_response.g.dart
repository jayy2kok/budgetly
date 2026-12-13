// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_pattern200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReportPattern200Response extends ReportPattern200Response {
  @override
  final String? patternId;
  @override
  final int? reportCount;
  @override
  final bool? removed;

  factory _$ReportPattern200Response(
          [void Function(ReportPattern200ResponseBuilder)? updates]) =>
      (ReportPattern200ResponseBuilder()..update(updates))._build();

  _$ReportPattern200Response._({this.patternId, this.reportCount, this.removed})
      : super._();
  @override
  ReportPattern200Response rebuild(
          void Function(ReportPattern200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReportPattern200ResponseBuilder toBuilder() =>
      ReportPattern200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReportPattern200Response &&
        patternId == other.patternId &&
        reportCount == other.reportCount &&
        removed == other.removed;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, patternId.hashCode);
    _$hash = $jc(_$hash, reportCount.hashCode);
    _$hash = $jc(_$hash, removed.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReportPattern200Response')
          ..add('patternId', patternId)
          ..add('reportCount', reportCount)
          ..add('removed', removed))
        .toString();
  }
}

class ReportPattern200ResponseBuilder
    implements
        Builder<ReportPattern200Response, ReportPattern200ResponseBuilder> {
  _$ReportPattern200Response? _$v;

  String? _patternId;
  String? get patternId => _$this._patternId;
  set patternId(String? patternId) => _$this._patternId = patternId;

  int? _reportCount;
  int? get reportCount => _$this._reportCount;
  set reportCount(int? reportCount) => _$this._reportCount = reportCount;

  bool? _removed;
  bool? get removed => _$this._removed;
  set removed(bool? removed) => _$this._removed = removed;

  ReportPattern200ResponseBuilder() {
    ReportPattern200Response._defaults(this);
  }

  ReportPattern200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _patternId = $v.patternId;
      _reportCount = $v.reportCount;
      _removed = $v.removed;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReportPattern200Response other) {
    _$v = other as _$ReportPattern200Response;
  }

  @override
  void update(void Function(ReportPattern200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReportPattern200Response build() => _build();

  _$ReportPattern200Response _build() {
    final _$result = _$v ??
        _$ReportPattern200Response._(
          patternId: patternId,
          reportCount: reportCount,
          removed: removed,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
