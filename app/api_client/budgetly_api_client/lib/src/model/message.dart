//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:budgetly_api_client/src/model/message_status.dart';
import 'package:budgetly_api_client/src/model/create_transaction_request.dart';
import 'package:budgetly_api_client/src/model/parse_source.dart';
import 'package:budgetly_api_client/src/model/non_financial_category.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'message.g.dart';

/// Message
///
/// Properties:
/// * [id] 
/// * [messageId] - Unique message identifier
/// * [userId] 
/// * [familyGroupId] 
/// * [sender] 
/// * [rawText] 
/// * [status] 
/// * [parseSource] 
/// * [nonFinancialCategory] 
/// * [matchedPatternId] - ID of the regex pattern that matched (if parseSource is REGEX_LOCAL)
/// * [parsedTransaction] 
/// * [linkedTransactionId] 
/// * [receivedAt] 
/// * [createdAt] 
/// * [errorMessage] - Reason a FAILED message could not be processed; null otherwise
@BuiltValue()
abstract class Message implements Built<Message, MessageBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  /// Unique message identifier
  @BuiltValueField(wireName: r'messageId')
  String? get messageId;

  @BuiltValueField(wireName: r'userId')
  String? get userId;

  @BuiltValueField(wireName: r'familyGroupId')
  String? get familyGroupId;

  @BuiltValueField(wireName: r'sender')
  String? get sender;

  @BuiltValueField(wireName: r'rawText')
  String? get rawText;

  @BuiltValueField(wireName: r'status')
  MessageStatus? get status;
  // enum statusEnum {  PENDING,  IN_PROGRESS,  PROCESSED,  FAILED,  CONFIRMED,  REJECTED,  IGNORED,  };

  @BuiltValueField(wireName: r'parseSource')
  ParseSource? get parseSource;
  // enum parseSourceEnum {  REGEX_LOCAL,  LLM_SERVER,  MANUAL,  };

  @BuiltValueField(wireName: r'nonFinancialCategory')
  NonFinancialCategory? get nonFinancialCategory;
  // enum nonFinancialCategoryEnum {  OTP,  PROMO,  PERSONAL,  DELIVERY,  UNKNOWN,  };

  /// ID of the regex pattern that matched (if parseSource is REGEX_LOCAL)
  @BuiltValueField(wireName: r'matchedPatternId')
  String? get matchedPatternId;

  @BuiltValueField(wireName: r'parsedTransaction')
  CreateTransactionRequest? get parsedTransaction;

  @BuiltValueField(wireName: r'linkedTransactionId')
  String? get linkedTransactionId;

  @BuiltValueField(wireName: r'receivedAt')
  DateTime? get receivedAt;

  @BuiltValueField(wireName: r'createdAt')
  DateTime? get createdAt;

  /// Reason a FAILED message could not be processed; null otherwise
  @BuiltValueField(wireName: r'errorMessage')
  String? get errorMessage;

  Message._();

  factory Message([void updates(MessageBuilder b)]) = _$Message;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MessageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Message> get serializer => _$MessageSerializer();
}

class _$MessageSerializer implements PrimitiveSerializer<Message> {
  @override
  final Iterable<Type> types = const [Message, _$Message];

  @override
  final String wireName = r'Message';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Message object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.messageId != null) {
      yield r'messageId';
      yield serializers.serialize(
        object.messageId,
        specifiedType: const FullType(String),
      );
    }
    if (object.userId != null) {
      yield r'userId';
      yield serializers.serialize(
        object.userId,
        specifiedType: const FullType(String),
      );
    }
    if (object.familyGroupId != null) {
      yield r'familyGroupId';
      yield serializers.serialize(
        object.familyGroupId,
        specifiedType: const FullType(String),
      );
    }
    if (object.sender != null) {
      yield r'sender';
      yield serializers.serialize(
        object.sender,
        specifiedType: const FullType(String),
      );
    }
    if (object.rawText != null) {
      yield r'rawText';
      yield serializers.serialize(
        object.rawText,
        specifiedType: const FullType(String),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(MessageStatus),
      );
    }
    if (object.parseSource != null) {
      yield r'parseSource';
      yield serializers.serialize(
        object.parseSource,
        specifiedType: const FullType(ParseSource),
      );
    }
    if (object.nonFinancialCategory != null) {
      yield r'nonFinancialCategory';
      yield serializers.serialize(
        object.nonFinancialCategory,
        specifiedType: const FullType(NonFinancialCategory),
      );
    }
    if (object.matchedPatternId != null) {
      yield r'matchedPatternId';
      yield serializers.serialize(
        object.matchedPatternId,
        specifiedType: const FullType(String),
      );
    }
    if (object.parsedTransaction != null) {
      yield r'parsedTransaction';
      yield serializers.serialize(
        object.parsedTransaction,
        specifiedType: const FullType(CreateTransactionRequest),
      );
    }
    if (object.linkedTransactionId != null) {
      yield r'linkedTransactionId';
      yield serializers.serialize(
        object.linkedTransactionId,
        specifiedType: const FullType(String),
      );
    }
    if (object.receivedAt != null) {
      yield r'receivedAt';
      yield serializers.serialize(
        object.receivedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.createdAt != null) {
      yield r'createdAt';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.errorMessage != null) {
      yield r'errorMessage';
      yield serializers.serialize(
        object.errorMessage,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Message object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MessageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'messageId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.messageId = valueDes;
          break;
        case r'userId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.userId = valueDes;
          break;
        case r'familyGroupId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.familyGroupId = valueDes;
          break;
        case r'sender':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sender = valueDes;
          break;
        case r'rawText':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.rawText = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(MessageStatus),
          ) as MessageStatus?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        case r'parseSource':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ParseSource),
          ) as ParseSource?;
          if (valueDes == null) continue;
          result.parseSource = valueDes;
          break;
        case r'nonFinancialCategory':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(NonFinancialCategory),
          ) as NonFinancialCategory?;
          if (valueDes == null) continue;
          result.nonFinancialCategory = valueDes;
          break;
        case r'matchedPatternId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.matchedPatternId = valueDes;
          break;
        case r'parsedTransaction':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(CreateTransactionRequest),
          ) as CreateTransactionRequest?;
          if (valueDes == null) continue;
          result.parsedTransaction.replace(valueDes);
          break;
        case r'linkedTransactionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.linkedTransactionId = valueDes;
          break;
        case r'receivedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.receivedAt = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.createdAt = valueDes;
          break;
        case r'errorMessage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.errorMessage = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Message deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MessageBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


