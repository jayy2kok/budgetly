import 'package:budgetly_api_client/budgetly_api_client.dart' as sdk;
import '../../models/transaction.dart';
import '../transaction_service.dart';
import 'api_client.dart';

/// Real API implementation of [TransactionService] backed by the
/// OpenAPI-generated [sdk.TransactionsApi].
class RemoteTransactionService implements TransactionService {
  final sdk.TransactionsApi _api =
      sdk.TransactionsApi(ApiClient.instance.dio, sdk.standardSerializers);

  @override
  Future<List<Transaction>> getTransactions(
    String familyGroupId, {
    int page = 0,
    int size = 20,
    TransactionType? type,
  }) async {
    final result = await _api.listTransactions(
      fid: familyGroupId,
      type: type == null ? null : _toSdkType(type.name.toUpperCase()),
      page: page,
      size: size,
    );
    final content = result.data?.content;
    if (content == null) return const [];
    return content.map(_toDomainTransaction).toList();
  }

  @override
  Future<Transaction> getTransaction(
      String familyGroupId, String id) async {
    final result = await _api.getTransaction(fid: familyGroupId, id: id);
    return _toDomainTransaction(result.data!);
  }

  @override
  Future<Transaction> createTransaction(
      String familyGroupId, Map<String, dynamic> data) async {
    final result = await _api.createTransaction(
      fid: familyGroupId,
      createTransactionRequest: sdk.CreateTransactionRequest(
        (b) {
          b.amount = (data['amount'] as num).toDouble();
          // Explicitly nullable: the generated builder defaults to the invalid
          // 'INRF', so pass the app's currency (null → omitted → backend INR).
          b.currency = data['currency'] as String?;
          b.merchant = data['merchant'] as String;
          b.type = _toSdkType((data['type'] as String?) ?? 'EXPENSE');

          final description = data['description'];
          if (description != null) b.description = description as String;

          final categoryId = data['categoryId'];
          if (categoryId != null) b.categoryId = categoryId as String;

          final sourceType = data['sourceType'];
          if (sourceType != null) {
            b.sourceType = sdk.SourceType.valueOf(sourceType as String);
          }

          final sourceRawText = data['sourceRawText'];
          if (sourceRawText != null) b.sourceRawText = sourceRawText as String;

          final matchedPatternId = data['matchedPatternId'];
          if (matchedPatternId != null) {
            b.matchedPatternId = matchedPatternId as String;
          }

          final accountLast4 = data['accountLast4'];
          if (accountLast4 != null) b.accountLast4 = accountLast4 as String;

          final bankName = data['bankName'];
          if (bankName != null) b.bankName = bankName as String;

          final notes = data['notes'];
          if (notes != null) b.notes = notes as String;

          b.transactionDate = _asDateTime(data['transactionDate']);
        },
      ),
    );
    return _toDomainTransaction(result.data!);
  }

  @override
  Future<Transaction> updateTransaction(
      String familyGroupId, String id, Map<String, dynamic> data) async {
    final result = await _api.updateTransaction(
      fid: familyGroupId,
      id: id,
      updateTransactionRequest: sdk.UpdateTransactionRequest(
        (b) {
          final amount = data['amount'];
          if (amount != null) b.amount = (amount as num).toDouble();

          final merchant = data['merchant'];
          if (merchant != null) b.merchant = merchant as String;

          final description = data['description'];
          if (description != null) b.description = description as String;

          final type = data['type'];
          if (type != null) b.type = _toSdkType(type as String);

          final categoryId = data['categoryId'];
          if (categoryId != null) b.categoryId = categoryId as String;

          final accountLast4 = data['accountLast4'];
          if (accountLast4 != null) b.accountLast4 = accountLast4 as String;

          final bankName = data['bankName'];
          if (bankName != null) b.bankName = bankName as String;

          final notes = data['notes'];
          if (notes != null) b.notes = notes as String;

          final transactionDate = data['transactionDate'];
          if (transactionDate != null) {
            b.transactionDate = _asDateTime(transactionDate);
          }
        },
      ),
    );
    return _toDomainTransaction(result.data!);
  }

  @override
  Future<void> deleteTransaction(String familyGroupId, String id) async {
    await _api.deleteTransaction(fid: familyGroupId, id: id);
  }

  Transaction _toDomainTransaction(sdk.Transaction t) => Transaction(
        id: t.id!,
        familyGroupId: t.familyGroupId!,
        createdByUserId: t.createdByUserId ?? '',
        categoryId: t.categoryId,
        amount: t.amount!,
        currency: t.currency ?? 'INR',
        merchant: t.merchant!,
        description: t.description,
        type: switch (t.type) {
          sdk.TransactionType.EXPENSE => TransactionType.expense,
          sdk.TransactionType.INCOME => TransactionType.income,
          sdk.TransactionType.SUBSCRIPTION => TransactionType.subscription,
          _ => TransactionType.expense,
        },
        sourceType: switch (t.sourceType) {
          sdk.SourceType.MANUAL => SourceType.manual,
          sdk.SourceType.REGEX_LOCAL => SourceType.regexLocal,
          sdk.SourceType.LLM_SERVER => SourceType.llmServer,
          _ => SourceType.manual,
        },
        sourceRawText: t.sourceRawText,
        matchedPatternId: t.matchedPatternId,
        accountLast4: t.accountLast4,
        bankName: t.bankName,
        notes: t.notes,
        transactionDate: t.transactionDate!,
        createdAt: t.createdAt!,
      );

  sdk.TransactionType _toSdkType(String type) =>
      sdk.TransactionType.valueOf(type);

  DateTime _asDateTime(dynamic value) {
    if (value is DateTime) return value;
    return DateTime.parse(value as String);
  }
}