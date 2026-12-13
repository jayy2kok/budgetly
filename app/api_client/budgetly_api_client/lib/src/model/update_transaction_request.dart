//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:budgetly_api_client/src/model/split_method.dart';
import 'package:budgetly_api_client/src/model/transaction_type.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_transaction_request.g.dart';

/// UpdateTransactionRequest
///
/// Properties:
/// * [amount] 
/// * [merchant] 
/// * [description] 
/// * [type] 
/// * [categoryId] 
/// * [splitMethod] 
/// * [splitConfig] 
/// * [accountLast4] - Last 4 digits of the account/card the transaction was made from
/// * [bankName] - Bank the account belongs to (e.g. HDFC Bank)
/// * [notes] 
/// * [transactionDate] 
@BuiltValue()
abstract class UpdateTransactionRequest implements Built<UpdateTransactionRequest, UpdateTransactionRequestBuilder> {
  @BuiltValueField(wireName: r'amount')
  double? get amount;

  @BuiltValueField(wireName: r'merchant')
  String? get merchant;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'type')
  TransactionType? get type;
  // enum typeEnum {  EXPENSE,  INCOME,  SUBSCRIPTION,  };

  @BuiltValueField(wireName: r'categoryId')
  String? get categoryId;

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
  DateTime? get transactionDate;

  UpdateTransactionRequest._();

  factory UpdateTransactionRequest([void updates(UpdateTransactionRequestBuilder b)]) = _$UpdateTransactionRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdateTransactionRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdateTransactionRequest> get serializer => _$UpdateTransactionRequestSerializer();
}

class _$UpdateTransactionRequestSerializer implements PrimitiveSerializer<UpdateTransactionRequest> {
  @override
  final Iterable<Type> types = const [UpdateTransactionRequest, _$UpdateTransactionRequest];

  @override
  final String wireName = r'UpdateTransactionRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdateTransactionRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.amount != null) {
      yield r'amount';
      yield serializers.serialize(
        object.amount,
        specifiedType: const FullType(double),
      );
    }
    if (object.merchant != null) {
      yield r'merchant';
      yield serializers.serialize(
        object.merchant,
        specifiedType: const FullType(String),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(TransactionType),
      );
    }
    if (object.categoryId != null) {
      yield r'categoryId';
      yield serializers.serialize(
        object.categoryId,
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
    if (object.transactionDate != null) {
      yield r'transactionDate';
      yield serializers.serialize(
        object.transactionDate,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdateTransactionRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UpdateTransactionRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.amount = valueDes;
          break;
        case r'merchant':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
            specifiedType: const FullType.nullable(TransactionType),
          ) as TransactionType?;
          if (valueDes == null) continue;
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
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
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
  UpdateTransactionRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdateTransactionRequestBuilder();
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


