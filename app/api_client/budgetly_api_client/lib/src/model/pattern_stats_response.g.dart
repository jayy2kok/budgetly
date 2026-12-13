// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pattern_stats_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PatternStatsResponse extends PatternStatsResponse {
  @override
  final int? totalPatterns;
  @override
  final int? totalSenders;
  @override
  final int? totalUsage;
  @override
  final BuiltList<PatternStatsResponseTopSendersInner>? topSenders;

  factory _$PatternStatsResponse(
          [void Function(PatternStatsResponseBuilder)? updates]) =>
      (PatternStatsResponseBuilder()..update(updates))._build();

  _$PatternStatsResponse._(
      {this.totalPatterns, this.totalSenders, this.totalUsage, this.topSenders})
      : super._();
  @override
  PatternStatsResponse rebuild(
          void Function(PatternStatsResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PatternStatsResponseBuilder toBuilder() =>
      PatternStatsResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PatternStatsResponse &&
        totalPatterns == other.totalPatterns &&
        totalSenders == other.totalSenders &&
        totalUsage == other.totalUsage &&
        topSenders == other.topSenders;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, totalPatterns.hashCode);
    _$hash = $jc(_$hash, totalSenders.hashCode);
    _$hash = $jc(_$hash, totalUsage.hashCode);
    _$hash = $jc(_$hash, topSenders.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PatternStatsResponse')
          ..add('totalPatterns', totalPatterns)
          ..add('totalSenders', totalSenders)
          ..add('totalUsage', totalUsage)
          ..add('topSenders', topSenders))
        .toString();
  }
}

class PatternStatsResponseBuilder
    implements Builder<PatternStatsResponse, PatternStatsResponseBuilder> {
  _$PatternStatsResponse? _$v;

  int? _totalPatterns;
  int? get totalPatterns => _$this._totalPatterns;
  set totalPatterns(int? totalPatterns) =>
      _$this._totalPatterns = totalPatterns;

  int? _totalSenders;
  int? get totalSenders => _$this._totalSenders;
  set totalSenders(int? totalSenders) => _$this._totalSenders = totalSenders;

  int? _totalUsage;
  int? get totalUsage => _$this._totalUsage;
  set totalUsage(int? totalUsage) => _$this._totalUsage = totalUsage;

  ListBuilder<PatternStatsResponseTopSendersInner>? _topSenders;
  ListBuilder<PatternStatsResponseTopSendersInner> get topSenders =>
      _$this._topSenders ??= ListBuilder<PatternStatsResponseTopSendersInner>();
  set topSenders(
          ListBuilder<PatternStatsResponseTopSendersInner>? topSenders) =>
      _$this._topSenders = topSenders;

  PatternStatsResponseBuilder() {
    PatternStatsResponse._defaults(this);
  }

  PatternStatsResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _totalPatterns = $v.totalPatterns;
      _totalSenders = $v.totalSenders;
      _totalUsage = $v.totalUsage;
      _topSenders = $v.topSenders?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PatternStatsResponse other) {
    _$v = other as _$PatternStatsResponse;
  }

  @override
  void update(void Function(PatternStatsResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PatternStatsResponse build() => _build();

  _$PatternStatsResponse _build() {
    _$PatternStatsResponse _$result;
    try {
      _$result = _$v ??
          _$PatternStatsResponse._(
            totalPatterns: totalPatterns,
            totalSenders: totalSenders,
            totalUsage: totalUsage,
            topSenders: _topSenders?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'topSenders';
        _topSenders?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PatternStatsResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
