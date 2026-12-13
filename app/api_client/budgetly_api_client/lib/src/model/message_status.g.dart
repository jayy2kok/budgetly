// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const MessageStatus _$PENDING = const MessageStatus._('PENDING');
const MessageStatus _$IN_PROGRESS = const MessageStatus._('IN_PROGRESS');
const MessageStatus _$PROCESSED = const MessageStatus._('PROCESSED');
const MessageStatus _$FAILED = const MessageStatus._('FAILED');
const MessageStatus _$CONFIRMED = const MessageStatus._('CONFIRMED');
const MessageStatus _$REJECTED = const MessageStatus._('REJECTED');
const MessageStatus _$IGNORED = const MessageStatus._('IGNORED');

MessageStatus _$valueOf(String name) {
  switch (name) {
    case 'PENDING':
      return _$PENDING;
    case 'IN_PROGRESS':
      return _$IN_PROGRESS;
    case 'PROCESSED':
      return _$PROCESSED;
    case 'FAILED':
      return _$FAILED;
    case 'CONFIRMED':
      return _$CONFIRMED;
    case 'REJECTED':
      return _$REJECTED;
    case 'IGNORED':
      return _$IGNORED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<MessageStatus> _$values =
    BuiltSet<MessageStatus>(const <MessageStatus>[
  _$PENDING,
  _$IN_PROGRESS,
  _$PROCESSED,
  _$FAILED,
  _$CONFIRMED,
  _$REJECTED,
  _$IGNORED,
]);

class _$MessageStatusMeta {
  const _$MessageStatusMeta();
  MessageStatus get PENDING => _$PENDING;
  MessageStatus get IN_PROGRESS => _$IN_PROGRESS;
  MessageStatus get PROCESSED => _$PROCESSED;
  MessageStatus get FAILED => _$FAILED;
  MessageStatus get CONFIRMED => _$CONFIRMED;
  MessageStatus get REJECTED => _$REJECTED;
  MessageStatus get IGNORED => _$IGNORED;
  MessageStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<MessageStatus> get values => _$values;
}

abstract class _$MessageStatusMixin {
  // ignore: non_constant_identifier_names
  _$MessageStatusMeta get MessageStatus => const _$MessageStatusMeta();
}

Serializer<MessageStatus> _$messageStatusSerializer =
    _$MessageStatusSerializer();

class _$MessageStatusSerializer implements PrimitiveSerializer<MessageStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PENDING': 'PENDING',
    'IN_PROGRESS': 'IN_PROGRESS',
    'PROCESSED': 'PROCESSED',
    'FAILED': 'FAILED',
    'CONFIRMED': 'CONFIRMED',
    'REJECTED': 'REJECTED',
    'IGNORED': 'IGNORED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PENDING': 'PENDING',
    'IN_PROGRESS': 'IN_PROGRESS',
    'PROCESSED': 'PROCESSED',
    'FAILED': 'FAILED',
    'CONFIRMED': 'CONFIRMED',
    'REJECTED': 'REJECTED',
    'IGNORED': 'IGNORED',
  };

  @override
  final Iterable<Type> types = const <Type>[MessageStatus];
  @override
  final String wireName = 'MessageStatus';

  @override
  Object serialize(Serializers serializers, MessageStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  MessageStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      MessageStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
