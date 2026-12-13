// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bulk_message_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BulkMessageItem extends BulkMessageItem {
  @override
  final String sender;
  @override
  final String rawText;
  @override
  final DateTime? receivedAt;

  factory _$BulkMessageItem([void Function(BulkMessageItemBuilder)? updates]) =>
      (BulkMessageItemBuilder()..update(updates))._build();

  _$BulkMessageItem._(
      {required this.sender, required this.rawText, this.receivedAt})
      : super._();
  @override
  BulkMessageItem rebuild(void Function(BulkMessageItemBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BulkMessageItemBuilder toBuilder() => BulkMessageItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BulkMessageItem &&
        sender == other.sender &&
        rawText == other.rawText &&
        receivedAt == other.receivedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sender.hashCode);
    _$hash = $jc(_$hash, rawText.hashCode);
    _$hash = $jc(_$hash, receivedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BulkMessageItem')
          ..add('sender', sender)
          ..add('rawText', rawText)
          ..add('receivedAt', receivedAt))
        .toString();
  }
}

class BulkMessageItemBuilder
    implements Builder<BulkMessageItem, BulkMessageItemBuilder> {
  _$BulkMessageItem? _$v;

  String? _sender;
  String? get sender => _$this._sender;
  set sender(String? sender) => _$this._sender = sender;

  String? _rawText;
  String? get rawText => _$this._rawText;
  set rawText(String? rawText) => _$this._rawText = rawText;

  DateTime? _receivedAt;
  DateTime? get receivedAt => _$this._receivedAt;
  set receivedAt(DateTime? receivedAt) => _$this._receivedAt = receivedAt;

  BulkMessageItemBuilder() {
    BulkMessageItem._defaults(this);
  }

  BulkMessageItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sender = $v.sender;
      _rawText = $v.rawText;
      _receivedAt = $v.receivedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BulkMessageItem other) {
    _$v = other as _$BulkMessageItem;
  }

  @override
  void update(void Function(BulkMessageItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BulkMessageItem build() => _build();

  _$BulkMessageItem _build() {
    final _$result = _$v ??
        _$BulkMessageItem._(
          sender: BuiltValueNullFieldError.checkNotNull(
              sender, r'BulkMessageItem', 'sender'),
          rawText: BuiltValueNullFieldError.checkNotNull(
              rawText, r'BulkMessageItem', 'rawText'),
          receivedAt: receivedAt,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
