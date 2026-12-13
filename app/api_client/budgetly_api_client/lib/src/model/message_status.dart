//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'message_status.g.dart';

class MessageStatus extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PENDING')
  static const MessageStatus PENDING = _$PENDING;
  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const MessageStatus IN_PROGRESS = _$IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'PROCESSED')
  static const MessageStatus PROCESSED = _$PROCESSED;
  @BuiltValueEnumConst(wireName: r'FAILED')
  static const MessageStatus FAILED = _$FAILED;
  @BuiltValueEnumConst(wireName: r'CONFIRMED')
  static const MessageStatus CONFIRMED = _$CONFIRMED;
  @BuiltValueEnumConst(wireName: r'REJECTED')
  static const MessageStatus REJECTED = _$REJECTED;
  @BuiltValueEnumConst(wireName: r'IGNORED')
  static const MessageStatus IGNORED = _$IGNORED;

  static Serializer<MessageStatus> get serializer => _$messageStatusSerializer;

  const MessageStatus._(String name): super(name);

  static BuiltSet<MessageStatus> get values => _$values;
  static MessageStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class MessageStatusMixin = Object with _$MessageStatusMixin;

