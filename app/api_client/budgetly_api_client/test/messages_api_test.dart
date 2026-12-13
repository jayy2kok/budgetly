import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';


/// tests for MessagesApi
void main() {
  final instance = BudgetlyApiClient().getMessagesApi();

  group(MessagesApi, () {
    // Bulk insert SMS messages for asynchronous processing
    //
    // Bulk inserts incoming messages with PENDING status to be processed asynchronously by the change stream consumer.
    //
    //Future<BulkMessageResponse> bulkInsertMessages(BulkMessageRequest bulkMessageRequest) async
    test('test bulkInsertMessages', () async {
      // TODO
    });

  });
}
