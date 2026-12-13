//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:budgetly_api_client/src/model/split_method.dart';
import 'package:budgetly_api_client/src/model/transaction_type.dart';
import 'package:built_collection/built_collection.dart';
import 'package:budgetly_api_client/src/model/source_type.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_transaction_request.g.dart';

/// CreateTransactionRequest
///
/// Properties:
/// * [amount] 
/// * [currency] 
/// * [merchant] 
/// * [description] 
/// * [type] 
/// * [categoryId] 
/// * [sourceType] 
/// * [sourceRawText] 
/// * [matchedPatternId] 
/// * [familyGroupId] 
/// * [splitMethod] 
/// * [splitConfig] 
/// * [accountLast4] - Last 4 digits of the account/card the transaction was made from
/// * [bankName] - Bank the account belongs to (e.g. HDFC Bank)
/// * [notes] 
/// * [transactionDate] 
@BuiltValue()
abstract class CreateTransactionRequest implements Built<CreateTransactionRequest, CreateTransactionRequestBuilder> {
  @BuiltValueField(wireName: r'amount')
  double get amount;

  @BuiltValueField(wireName: r'currency')
  String? get currency;

  @BuiltValueField(wireName: r'merchant')
  String get merchant;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'type')
  TransactionType get type;
  // enum typeEnum {  EXPENSE,  INCOME,  SUBSCRIPTION,  };

  @BuiltValueField(wireName: r'categoryId')
  String? get categoryId;

  @BuiltValueField(wireName: r'sourceType')
  SourceType? get sourceType;
  // enum sourceTypeEnum {  MANUAL,  REGEX_LOCAL,  LLM_SERVER,  };

  @BuiltValueField(wireName: r'sourceRawText')
  String? get sourceRawText;

  @BuiltValueField(wireName: r'matchedPatternId')
  String? get matchedPatternId;

  @BuiltValueField(wireName: r'familyGroupId')
  String? get familyGroupId;

  @BuiltValueField(wireName: r'splitMethod')
  SplitMethod? get splitMethod;
  // enum splitMethodEnum {  PERSONAL,  PERCENT,  SHARE,  };

  @BuiltValueField(wireName: r'splitConfig')
  BuiltMap<String, num>? get splitConfig;

  /// Last 4 digits of the account/card the transaction was made from
  @BuiltValueField(wireName: r'accountLast4')
  String? get accountLast4;

  /// Bank the account belongs to (e.g. HDFC Bank)
  @BuiltValueField(wireName: r'bankName')
  String? get bankName;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'transactionDate')
  DateTime get transactionDate;

  CreateTransactionRequest._();

  factory CreateTransactionRequest([void updates(CreateTransactionRequestBuilder b)]) = _$CreateTransactionRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreateTransactionRequestBuilder b) => b
      ..currency = 'INRF';

  @BuiltValueSerializer(custom: true)
  static Serializer<CreateTransactionRequest> get serializer => _$CreateTransactionRequestSerializer();
}

class _$CreateTransactionRequestSerializer implements PrimitiveSerializer<CreateTransactionRequest> {
  @override
  final Iterable<Type> types = const [CreateTransactionRequest, _$CreateTransactionRequest];

  @override
  final String wireName = r'CreateTransactionRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreateTransactionRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(double),
    );
    if (object.currency != null) {
      yield r'currency';
      yield serializers.serialize(
        object.currency,
        specifiedType: const FullType(String),
      );
    }
    yield r'merchant';
    yield serializers.serialize(
      object.merchant,
      specifiedType: const FullType(String),
    );
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(TransactionType),
    );
    if (object.categoryId != null) {
      yield r'categoryId';
      yield serializers.serialize(
        object.categoryId,
        specifiedType: const FullType(String),
      );
    }
    if (object.sourceType != null) {
      yield r'sourceType';
      yield serializers.serialize(
        object.sourceType,
        specifiedType: const FullType(SourceType),
      );
    }
    if (object.sourceRawText != null) {
      yield r'sourceRawText';
      yield serializers.serialize(
        object.sourceRawText,
        specifiedType: const FullType(String),
      );
    }
    if (object.matchedPatternId != null) {
      yield r'matchedPatternId';
      yield serializers.serialize(
        object.matchedPatternId,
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
    if (object.splitMethod != null) {
      yield r'splitMethod';
      yield serializers.serialize(
        object.splitMethod,
        specifiedType: const FullType(SplitMethod),
      );
    }
    if (object.splitConfig != null) {
      yield r'splitConfig';
      yield serializers.serialize(
        object.splitConfig,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType(num)]),
      );
    }
    if (object.accountLast4 != null) {
      yield r'accountLast4';
      yield serializers.serialize(
        object.accountLast4,
        specifiedType: const FullType(String),
      );
    }
    if (object.bankName != null) {
      yield r'bankName';
      yield serializers.serialize(
        object.bankName,
        specifiedType: const FullType(String),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType(String),
      );
    }
    yield r'transactionDate';
    yield serializers.serialize(
      object.transactionDate,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CreateTransactionRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CreateTransactionRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(double),
          ) as double;
          result.amount = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currency = valueDes;
          break;
        case r'merchant':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.merchant = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TransactionType),
          ) as TransactionType;
          result.type = valueDes;
          break;
        case r'categoryId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.categoryId = valueDes;
          break;
        case r'sourceType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SourceType),
          ) as SourceType?;
          if (valueDes == null) continue;
          result.sourceType = valueDes;
          break;
        case r'sourceRawText':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sourceRawText = valueDes;
          break;
        case r'matchedPatternId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.matchedPatternId = valueDes;
          break;
        case r'familyGroupId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.familyGroupId = valueDes;
          break;
        case r'splitMethod':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SplitMethod),
          ) as SplitMethod?;
          if (valueDes == null) continue;
          result.splitMethod = valueDes;
          break;
        case r'splitConfig':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(num)]),
          ) as BuiltMap<String, num>?;
          if (valueDes == null) continue;
          result.splitConfig.replace(valueDes);
          break;
        case r'accountLast4':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.accountLast4 = valueDes;
          break;
        case r'bankName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.bankName = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'transactionDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.transactionDate = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CreateTransactionRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreateTransactionRequestBuilder();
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


