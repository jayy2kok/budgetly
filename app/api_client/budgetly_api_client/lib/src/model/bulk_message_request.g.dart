// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bulk_message_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BulkMessageRequest extends BulkMessageRequest {
  @override
  final String? familyGroupId;
  @override
  final BuiltList<BulkMessageItem> messages;

  factory _$BulkMessageRequest(
          [void Function(BulkMessageRequestBuilder)? updates]) =>
      (BulkMessageRequestBuilder()..update(updates))._build();

  _$BulkMessageRequest._({this.familyGroupId, required this.messages})
      : super._();
  @override
  BulkMessageRequest rebuild(
          void Function(BulkMessageRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BulkMessageRequestBuilder toBuilder() =>
      BulkMessageRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BulkMessageRequest &&
        familyGroupId == other.familyGroupId &&
        messages == other.messages;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, familyGroupId.hashCode);
    _$hash = $jc(_$hash, messages.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BulkMessageRequest')
          ..add('familyGroupId', familyGroupId)
          ..add('messages', messages))
        .toString();
  }
}

class BulkMessageRequestBuilder
    implements Builder<BulkMessageRequest, BulkMessageRequestBuilder> {
  _$BulkMessageRequest? _$v;

  String? _familyGroupId;
  String? get familyGroupId => _$this._familyGroupId;
  set familyGroupId(String? familyGroupId) =>
      _$this._familyGroupId = familyGroupId;

  ListBuilder<BulkMessageItem>? _messages;
  ListBuilder<BulkMessageItem> get messages =>
      _$this._messages ??= ListBuilder<BulkMessageItem>();
  set messages(ListBuilder<BulkMessageItem>? messages) =>
      _$this._messages = messages;

  BulkMessageRequestBuilder() {
    BulkMessageRequest._defaults(this);
  }

  BulkMessageRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _familyGroupId = $v.familyGroupId;
      _messages = $v.messages.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BulkMessageRequest other) {
    _$v = other as _$BulkMessageRequest;
  }

  @override
  void update(void Function(BulkMessageRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BulkMessageRequest build() => _build();

  _$BulkMessageRequest _build() {
    _$BulkMessageRequest _$result;
    try {
      _$result = _$v ??
          _$BulkMessageRequest._(
            familyGroupId: familyGroupId,
            messages: messages.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'messages';
        messages.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BulkMessageRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
