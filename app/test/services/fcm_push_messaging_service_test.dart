import 'package:flutter_test/flutter_test.dart';

import 'package:budgetly/services/push/fcm_push_messaging_service.dart';
import 'package:budgetly/services/push/push_messaging_service.dart';

/// Firebase initialisation fails when no google-services.json is configured
/// (CI and local builds). The adapter must degrade to a no-op instead of
/// breaking the app.
FcmPushMessagingService _unconfigured() =>
    FcmPushMessagingService(
      initializeFirebase: () async => throw StateError('no Firebase project'),
    );

void main() {
  group('FcmPushMessagingService without a Firebase project', () {
    test('returns no token and no initial message', () async {
      final service = _unconfigured();

      expect(await service.getToken(), isNull);
      expect(await service.getInitialMessage(), isNull);
    });

    test('all streams are empty rather than throwing', () async {
      final service = _unconfigured();

      await expectLater(service.onTokenRefresh, emitsDone);
      await expectLater(service.onMessageOpened, emitsDone);
      await expectLater(service.onForegroundMessage, emitsDone);
    });
  });

  group('payloadFromRemoteMessageData', () {
    test('keeps the visible fields and coerces data to strings', () {
      final payload = payloadFromRemoteMessageData(
        const {
          'type': 'EXPENSE_ALERT',
          'transactionId': 'tx-42',
          'retryCount': 3,
          'ignored': null,
        },
        title: 'New expense',
        body: '₹4,710 at AMAZON',
      );

      expect(payload.title, 'New expense');
      expect(payload.body, '₹4,710 at AMAZON');
      expect(payload.type, 'EXPENSE_ALERT');
      expect(payload.transactionId, 'tx-42');
      expect(payload.data['retryCount'], '3');
      expect(payload.data.containsKey('ignored'), isFalse);
      expect(pushTapLocation(payload), '/transaction/tx-42');
    });

    test('routes nothing when the payload is not an expense alert', () {
      final payload = payloadFromRemoteMessageData(const {
        'type': 'SOMETHING_ELSE',
        'transactionId': 'tx-42',
      });

      expect(pushTapLocation(payload), isNull);
    });
  });

  group('payloadFromRaw', () {
    test('maps an FCM string map directly', () {
      final payload = payloadFromRaw(
        const {'type': 'EXPENSE_ALERT', 'transactionId': 'tx-9'},
        title: 'Alert',
      );

      expect(payload.title, 'Alert');
      expect(payload.body, isNull);
      expect(pushTapLocation(payload), '/transaction/tx-9');
    });
  });
}
