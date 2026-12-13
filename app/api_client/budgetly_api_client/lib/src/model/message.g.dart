// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Message extends Message {
  @override
  final String? id;
  @override
  final String? messageId;
  @override
  final String? userId;
  @override
  final String? familyGroupId;
  @override
  final String? sender;
  @override
  final String? rawText;
  @override
  final MessageStatus? status;
  @override
  final ParseSource? parseSource;
  @override
  final NonFinancialCategory? nonFinancialCategory;
  @override
  final String? matchedPatternId;
  @override
  final CreateTransactionRequest? parsedTransaction;
  @override
  final String? linkedTransactionId;
  @override
  final DateTime? receivedAt;
  @override
  final DateTime? createdAt;
  @override
  final String? errorMessage;

  factory _$Message([void Function(MessageBuilder)? updates]) =>
      (MessageBuilder()..update(updates))._build();

  _$Message._(
      {this.id,
      this.messageId,
      this.userId,
      this.familyGroupId,
      this.sender,
      this.rawText,
      this.status,
      this.parseSource,
      this.nonFinancialCategory,
      this.matchedPatternId,
      this.parsedTransaction,
      this.linkedTransactionId,
      this.receivedAt,
      this.createdAt,
      this.errorMessage})
      : super._();
  @override
  Message rebuild(void Function(MessageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MessageBuilder toBuilder() => MessageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Message &&
        id == other.id &&
        messageId == other.messageId &&
        userId == other.userId &&
        familyGroupId == other.familyGroupId &&
        sender == other.sender &&
        rawText == other.rawText &&
        status == other.status &&
        parseSource == other.parseSource &&
        nonFinancialCategory == other.nonFinancialCategory &&
        matchedPatternId == other.matchedPatternId &&
        parsedTransaction == other.parsedTransaction &&
        linkedTransactionId == other.linkedTransactionId &&
        receivedAt == other.receivedAt &&
        createdAt == other.createdAt &&
        errorMessage == other.errorMessage;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, messageId.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jc(_$hash, familyGroupId.hashCode);
    _$hash = $jc(_$hash, sender.hashCode);
    _$hash = $jc(_$hash, rawText.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, parseSource.hashCode);
    _$hash = $jc(_$hash, nonFinancialCategory.hashCode);
    _$hash = $jc(_$hash, matchedPatternId.hashCode);
    _$hash = $jc(_$hash, parsedTransaction.hashCode);
    _$hash = $jc(_$hash, linkedTransactionId.hashCode);
    _$hash = $jc(_$hash, receivedAt.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, errorMessage.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Message')
          ..add('id', id)
          ..add('messageId', messageId)
          ..add('userId', userId)
          ..add('familyGroupId', familyGroupId)
          ..add('sender', sender)
          ..add('rawText', rawText)
          ..add('status', status)
          ..add('parseSource', parseSource)
          ..add('nonFinancialCategory', nonFinancialCategory)
          ..add('matchedPatternId', matchedPatternId)
          ..add('parsedTransaction', parsedTransaction)
          ..add('linkedTransactionId', linkedTransactionId)
          ..add('receivedAt', receivedAt)
          ..add('createdAt', createdAt)
          ..add('errorMessage', errorMessage))
        .toString();
  }
}

class MessageBuilder implements Builder<Message, MessageBuilder> {
  _$Message? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _messageId;
  String? get messageId => _$this._messageId;
  set messageId(String? messageId) => _$this._messageId = messageId;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  String? _familyGroupId;
  String? get familyGroupId => _$this._familyGroupId;
  set familyGroupId(String? familyGroupId) =>
      _$this._familyGroupId = familyGroupId;

  String? _sender;
  String? get sender => _$this._sender;
  set sender(String? sender) => _$this._sender = sender;

  String? _rawText;
  String? get rawText => _$this._rawText;
  set rawText(String? rawText) => _$this._rawText = rawText;

  MessageStatus? _status;
  MessageStatus? get status => _$this._status;
  set status(MessageStatus? status) => _$this._status = status;

  ParseSource? _parseSource;
  ParseSource? get parseSource => _$this._parseSource;
  set parseSource(ParseSource? parseSource) =>
      _$this._parseSource = parseSource;

  NonFinancialCategory? _nonFinancialCategory;
  NonFinancialCategory? get nonFinancialCategory =>
      _$this._nonFinancialCategory;
  set nonFinancialCategory(NonFinancialCategory? nonFinancialCategory) =>
      _$this._nonFinancialCategory = nonFinancialCategory;

  String? _matchedPatternId;
  String? get matchedPatternId => _$this._matchedPatternId;
  set matchedPatternId(String? matchedPatternId) =>
      _$this._matchedPatternId = matchedPatternId;

  CreateTransactionRequestBuilder? _parsedTransaction;
  CreateTransactionRequestBuilder get parsedTransaction =>
      _$this._parsedTransaction ??= CreateTransactionRequestBuilder();
  set parsedTransaction(CreateTransactionRequestBuilder? parsedTransaction) =>
      _$this._parsedTransaction = parsedTransaction;

  String? _linkedTransactionId;
  String? get linkedTransactionId => _$this._linkedTransactionId;
  set linkedTransactionId(String? linkedTransactionId) =>
      _$this._linkedTransactionId = linkedTransactionId;

  DateTime? _receivedAt;
  DateTime? get receivedAt => _$this._receivedAt;
  set receivedAt(DateTime? receivedAt) => _$this._receivedAt = receivedAt;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _errorMessage;
  String? get errorMessage => _$this._errorMessage;
  set errorMessage(String? errorMessage) => _$this._errorMessage = errorMessage;

  MessageBuilder() {
    Message._defaults(this);
  }

  MessageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _messageId = $v.messageId;
      _userId = $v.userId;
      _familyGroupId = $v.familyGroupId;
      _sender = $v.sender;
      _rawText = $v.rawText;
      _status = $v.status;
      _parseSource = $v.parseSource;
      _nonFinancialCategory = $v.nonFinancialCategory;
      _matchedPatternId = $v.matchedPatternId;
      _parsedTransaction = $v.parsedTransaction?.toBuilder();
      _linkedTransactionId = $v.linkedTransactionId;
      _receivedAt = $v.receivedAt;
      _createdAt = $v.createdAt;
      _errorMessage = $v.errorMessage;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Message other) {
    _$v = other as _$Message;
  }

  @override
  void update(void Function(MessageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Message build() => _build();

  _$Message _build() {
    _$Message _$result;
    try {
      _$result = _$v ??
          _$Message._(
            id: id,
            messageId: messageId,
            userId: userId,
            familyGroupId: familyGroupId,
            sender: sender,
            rawText: rawText,
            status: status,
            parseSource: parseSource,
            nonFinancialCategory: nonFinancialCategory,
            matchedPatternId: matchedPatternId,
            parsedTransaction: _parsedTransaction?.build(),
            linkedTransactionId: linkedTransactionId,
            receivedAt: receivedAt,
            createdAt: createdAt,
            errorMessage: errorMessage,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'parsedTransaction';
        _parsedTransaction?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'Message', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
