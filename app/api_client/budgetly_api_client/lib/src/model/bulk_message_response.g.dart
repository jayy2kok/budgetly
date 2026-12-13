// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bulk_message_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BulkMessageResponse extends BulkMessageResponse {
  @override
  final String? status;
  @override
  final int? acceptedCount;
  @override
  final BuiltList<String>? messageIds;
  @override
  final BuiltList<Message>? messages;

  factory _$BulkMessageResponse(
          [void Function(BulkMessageResponseBuilder)? updates]) =>
      (BulkMessageResponseBuilder()..update(updates))._build();

  _$BulkMessageResponse._(
      {this.status, this.acceptedCount, this.messageIds, this.messages})
      : super._();
  @override
  BulkMessageResponse rebuild(
          void Function(BulkMessageResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BulkMessageResponseBuilder toBuilder() =>
      BulkMessageResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BulkMessageResponse &&
        status == other.status &&
        acceptedCount == other.acceptedCount &&
        messageIds == other.messageIds &&
        messages == other.messages;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, acceptedCount.hashCode);
    _$hash = $jc(_$hash, messageIds.hashCode);
    _$hash = $jc(_$hash, messages.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BulkMessageResponse')
          ..add('status', status)
          ..add('acceptedCount', acceptedCount)
          ..add('messageIds', messageIds)
          ..add('messages', messages))
        .toString();
  }
}

class BulkMessageResponseBuilder
    implements Builder<BulkMessageResponse, BulkMessageResponseBuilder> {
  _$BulkMessageResponse? _$v;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  int? _acceptedCount;
  int? get acceptedCount => _$this._acceptedCount;
  set acceptedCount(int? acceptedCount) =>
      _$this._acceptedCount = acceptedCount;

  ListBuilder<String>? _messageIds;
  ListBuilder<String> get messageIds =>
      _$this._messageIds ??= ListBuilder<String>();
  set messageIds(ListBuilder<String>? messageIds) =>
      _$this._messageIds = messageIds;

  ListBuilder<Message>? _messages;
  ListBuilder<Message> get messages =>
      _$this._messages ??= ListBuilder<Message>();
  set messages(ListBuilder<Message>? messages) => _$this._messages = messages;

  BulkMessageResponseBuilder() {
    BulkMessageResponse._defaults(this);
  }

  BulkMessageResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _status = $v.status;
      _acceptedCount = $v.acceptedCount;
      _messageIds = $v.messageIds?.toBuilder();
      _messages = $v.messages?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BulkMessageResponse other) {
    _$v = other as _$BulkMessageResponse;
  }

  @override
  void update(void Function(BulkMessageResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BulkMessageResponse build() => _build();

  _$BulkMessageResponse _build() {
    _$BulkMessageResponse _$result;
    try {
      _$result = _$v ??
          _$BulkMessageResponse._(
            status: status,
            acceptedCount: acceptedCount,
            messageIds: _messageIds?.build(),
            messages: _messages?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'messageIds';
        _messageIds?.build();
        _$failedField = 'messages';
        _messages?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BulkMessageResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
