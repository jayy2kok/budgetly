import 'package:budgetly_api_client/budgetly_api_client.dart' as sdk;
import '../message_service.dart';
import 'api_client.dart';

/// Real API implementation of [MessageService] backed by the OpenAPI-generated
/// [sdk.MessagesApi].
class RemoteMessageService implements MessageService {
  final sdk.MessagesApi _api = sdk.MessagesApi(
    ApiClient.instance.dio,
    sdk.standardSerializers,
  );

  @override
  Future<int> bulkInsertMessages({
    required String familyGroupId,
    required List<Map<String, String>> messages,
  }) async {
    if (messages.isEmpty) return 0;
    // The change-stream listener processes these asynchronously (202 ACCEPTED).
    final response = await _api.bulkInsertMessages(
      bulkMessageRequest: sdk.BulkMessageRequest((b) {
        b.familyGroupId = familyGroupId;
        b.messages.replace([
          for (final m in messages)
            sdk.BulkMessageItem((item) {
              item.sender = m['sender']!;
              item.rawText = m['rawText']!;
              final receivedAt = m['receivedAt'];
              if (receivedAt != null) {
                // The generated serializer rejects non-UTC DateTimes
                // (Iso8601DateTimeSerializer), so normalize explicitly.
                item.receivedAt = DateTime.parse(receivedAt).toUtc();
              }
            }),
        ]);
      }),
    );
    return response.data?.acceptedCount ?? messages.length;
  }
}
