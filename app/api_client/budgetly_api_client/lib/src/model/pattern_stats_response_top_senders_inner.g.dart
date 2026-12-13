// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pattern_stats_response_top_senders_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PatternStatsResponseTopSendersInner
    extends PatternStatsResponseTopSendersInner {
  @override
  final String? sender;
  @override
  final int? patternCount;
  @override
  final int? totalUsage;

  factory _$PatternStatsResponseTopSendersInner(
          [void Function(PatternStatsResponseTopSendersInnerBuilder)?
              updates]) =>
      (PatternStatsResponseTopSendersInnerBuilder()..update(updates))._build();

  _$PatternStatsResponseTopSendersInner._(
      {this.sender, this.patternCount, this.totalUsage})
      : super._();
  @override
  PatternStatsResponseTopSendersInner rebuild(
          void Function(PatternStatsResponseTopSendersInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PatternStatsResponseTopSendersInnerBuilder toBuilder() =>
      PatternStatsResponseTopSendersInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PatternStatsResponseTopSendersInner &&
        sender == other.sender &&
        patternCount == other.patternCount &&
        totalUsage == other.totalUsage;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sender.hashCode);
    _$hash = $jc(_$hash, patternCount.hashCode);
    _$hash = $jc(_$hash, totalUsage.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PatternStatsResponseTopSendersInner')
          ..add('sender', sender)
          ..add('patternCount', patternCount)
          ..add('totalUsage', totalUsage))
        .toString();
  }
}

class PatternStatsResponseTopSendersInnerBuilder
    implements
        Builder<PatternStatsResponseTopSendersInner,
            PatternStatsResponseTopSendersInnerBuilder> {
  _$PatternStatsResponseTopSendersInner? _$v;

  String? _sender;
  String? get sender => _$this._sender;
  set sender(String? sender) => _$this._sender = sender;

  int? _patternCount;
  int? get patternCount => _$this._patternCount;
  set patternCount(int? patternCount) => _$this._patternCount = patternCount;

  int? _totalUsage;
  int? get totalUsage => _$this._totalUsage;
  set totalUsage(int? totalUsage) => _$this._totalUsage = totalUsage;

  PatternStatsResponseTopSendersInnerBuilder() {
    PatternStatsResponseTopSendersInner._defaults(this);
  }

  PatternStatsResponseTopSendersInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sender = $v.sender;
      _patternCount = $v.patternCount;
      _totalUsage = $v.totalUsage;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PatternStatsResponseTopSendersInner other) {
    _$v = other as _$PatternStatsResponseTopSendersInner;
  }

  @override
  void update(
      void Function(PatternStatsResponseTopSendersInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PatternStatsResponseTopSendersInner build() => _build();

  _$PatternStatsResponseTopSendersInner _build() {
    final _$result = _$v ??
        _$PatternStatsResponseTopSendersInner._(
          sender: sender,
          patternCount: patternCount,
          totalUsage: totalUsage,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
