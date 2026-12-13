import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';


/// tests for TransactionsApi
void main() {
  final instance = BudgetlyApiClient().getTransactionsApi();

  group(TransactionsApi, () {
    // Create a transaction
    //
    //Future<Transaction> createTransaction(String fid, CreateTransactionRequest createTransactionRequest) async
    test('test createTransaction', () async {
      // TODO
    });

    // Delete transaction
    //
    //Future deleteTransaction(String fid, String id) async
    test('test deleteTransaction', () async {
      // TODO
    });

    // Get transaction detail
    //
    //Future<Transaction> getTransaction(String fid, String id) async
    test('test getTransaction', () async {
      // TODO
    });

    // List transactions (paginated, filterable)
    //
    //Future<TransactionPage> listTransactions(String fid, { TransactionType type, Date startDate, Date endDate, String categoryId, String createdByUserId, int page, int size, String sort }) async
    test('test listTransactions', () async {
      // TODO
    });

    // Update transaction
    //
    //Future<Transaction> updateTransaction(String fid, String id, UpdateTransactionRequest updateTransactionRequest) async
    test('test updateTransaction', () async {
      // TODO
    });

  });
}
