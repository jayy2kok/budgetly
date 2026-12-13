// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pattern_report_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PatternReportRequest extends PatternReportRequest {
  @override
  final String reason;
  @override
  final String? sampleMessage;

  factory _$PatternReportRequest(
          [void Function(PatternReportRequestBuilder)? updates]) =>
      (PatternReportRequestBuilder()..update(updates))._build();

  _$PatternReportRequest._({required this.reason, this.sampleMessage})
      : super._();
  @override
  PatternReportRequest rebuild(
          void Function(PatternReportRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PatternReportRequestBuilder toBuilder() =>
      PatternReportRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PatternReportRequest &&
        reason == other.reason &&
        sampleMessage == other.sampleMessage;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, sampleMessage.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PatternReportRequest')
          ..add('reason', reason)
          ..add('sampleMessage', sampleMessage))
        .toString();
  }
}

class PatternReportRequestBuilder
    implements Builder<PatternReportRequest, PatternReportRequestBuilder> {
  _$PatternReportRequest? _$v;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _sampleMessage;
  String? get sampleMessage => _$this._sampleMessage;
  set sampleMessage(String? sampleMessage) =>
      _$this._sampleMessage = sampleMessage;

  PatternReportRequestBuilder() {
    PatternReportRequest._defaults(this);
  }

  PatternReportRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reason = $v.reason;
      _sampleMessage = $v.sampleMessage;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PatternReportRequest other) {
    _$v = other as _$PatternReportRequest;
  }

  @override
  void update(void Function(PatternReportRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PatternReportRequest build() => _build();

  _$PatternReportRequest _build() {
    final _$result = _$v ??
        _$PatternReportRequest._(
          reason: BuiltValueNullFieldError.checkNotNull(
              reason, r'PatternReportRequest', 'reason'),
          sampleMessage: sampleMessage,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
