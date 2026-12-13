// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_pattern_senders200_response_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GetPatternSenders200ResponseInner
    extends GetPatternSenders200ResponseInner {
  @override
  final String? sender;
  @override
  final int? patternCount;

  factory _$GetPatternSenders200ResponseInner(
          [void Function(GetPatternSenders200ResponseInnerBuilder)? updates]) =>
      (GetPatternSenders200ResponseInnerBuilder()..update(updates))._build();

  _$GetPatternSenders200ResponseInner._({this.sender, this.patternCount})
      : super._();
  @override
  GetPatternSenders200ResponseInner rebuild(
          void Function(GetPatternSenders200ResponseInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GetPatternSenders200ResponseInnerBuilder toBuilder() =>
      GetPatternSenders200ResponseInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GetPatternSenders200ResponseInner &&
        sender == other.sender &&
        patternCount == other.patternCount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sender.hashCode);
    _$hash = $jc(_$hash, patternCount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GetPatternSenders200ResponseInner')
          ..add('sender', sender)
          ..add('patternCount', patternCount))
        .toString();
  }
}

class GetPatternSenders200ResponseInnerBuilder
    implements
        Builder<GetPatternSenders200ResponseInner,
            GetPatternSenders200ResponseInnerBuilder> {
  _$GetPatternSenders200ResponseInner? _$v;

  String? _sender;
  String? get sender => _$this._sender;
  set sender(String? sender) => _$this._sender = sender;

  int? _patternCount;
  int? get patternCount => _$this._patternCount;
  set patternCount(int? patternCount) => _$this._patternCount = patternCount;

  GetPatternSenders200ResponseInnerBuilder() {
    GetPatternSenders200ResponseInner._defaults(this);
  }

  GetPatternSenders200ResponseInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sender = $v.sender;
      _patternCount = $v.patternCount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GetPatternSenders200ResponseInner other) {
    _$v = other as _$GetPatternSenders200ResponseInner;
  }

  @override
  void update(
      void Function(GetPatternSenders200ResponseInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GetPatternSenders200ResponseInner build() => _build();

  _$GetPatternSenders200ResponseInner _build() {
    final _$result = _$v ??
        _$GetPatternSenders200ResponseInner._(
          sender: sender,
          patternCount: patternCount,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
