import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:budgetly/app.dart';
import 'package:budgetly/data/category_service.dart';
import 'package:budgetly/data/mock/sample_data.dart';
import 'package:budgetly/data/transaction_service.dart';
import 'package:budgetly/models/category.dart';
import 'package:budgetly/models/transaction.dart';
import 'package:budgetly/providers/auth_provider.dart';
import 'package:budgetly/providers/family_provider.dart';
import 'package:budgetly/providers/preferences_provider.dart';
import 'package:budgetly/providers/push_providers.dart';
import 'package:budgetly/providers/service_providers.dart';
import 'package:budgetly/screens/expense/transaction_detail_screen.dart';
import 'package:budgetly/services/push/push_messaging_service.dart';

class _FakePushMessaging implements PushMessagingService {
  _FakePushMessaging({this.initialMessage});

  final PushNotificationPayload? initialMessage;
  final StreamController<PushNotificationPayload> foreground =
      StreamController.broadcast();

  @override
  Future<String?> getToken() async => null;

  @override
  Stream<String> get onTokenRefresh => const Stream.empty();

  @override
  Stream<PushNotificationPayload> get onMessageOpened => const Stream.empty();

  @override
  Stream<PushNotificationPayload> get onForegroundMessage => foreground.stream;

  @override
  Future<PushNotificationPayload?> getInitialMessage() async => initialMessage;

  Future<void> dispose() => foreground.close();
}

/// Starts signed out and lets the test complete the sign-in transition so the
/// login screen's redirect listener fires.
class _ControllableAuthNotifier extends AuthNotifier {
  @override
  AuthState build() => const AuthState(status: AuthStatus.unauthenticated);

  void authenticate() {
    state = AuthState(status: AuthStatus.authenticated, user: SampleData.user1);
  }
}

class _FakePreferencesNotifier extends PreferencesNotifier {
  _FakePreferencesNotifier(this._state);

  final PreferencesState _state;

  @override
  PreferencesState build() => _state;

  @override
  Future<void> ensureLoaded() async {}
}

class _SeededFamilyNotifier extends FamilyNotifier {
  @override
  FamilyState build() => FamilyState(
    currentFamily: SampleData.familyGroup,
    members: SampleData.members,
  );

  @override
  Future<void> loadMyFamily() async {}
}

/// Returns the sample transaction without a timer or network call.
class _ImmediateTransactionService implements TransactionService {
  final Transaction _transaction = SampleData.transactions.first;

  @override
  Future<Transaction> getTransaction(String familyGroupId, String id) async =>
      _transaction;

  @override
  Future<List<Transaction>> getTransactions(
    String familyGroupId, {
    int page = 0,
    int size = 20,
    TransactionType? type,
  }) async => [_transaction];

  @override
  Future<Transaction> createTransaction(
    String familyGroupId,
    Map<String, dynamic> data,
  ) async => throw UnimplementedError();

  @override
  Future<Transaction> updateTransaction(
    String familyGroupId,
    String id,
    Map<String, dynamic> data,
  ) async => _transaction;

  @override
  Future<void> deleteTransaction(String familyGroupId, String id) async {}
}

class _FakeCategoryService implements CategoryService {
  @override
  Future<List<Category>> getCategories(String familyGroupId) async => const [];

  @override
  Future<Category> createCategory(
    String familyGroupId,
    Map<String, dynamic> data,
  ) async => throw UnimplementedError();

  @override
  Future<Category> updateCategory(
    String familyGroupId,
    String id,
    Map<String, dynamic> data,
  ) async => throw UnimplementedError();

  @override
  Future<void> deleteCategory(String familyGroupId, String id) async {}
}

typedef _AppHarness = ({
  ProviderContainer container,
  _FakePushMessaging messaging,
});

Future<_AppHarness> _pumpPushApp(
  WidgetTester tester, {
  required bool pushNotifications,
  PushNotificationPayload? initialMessage,
}) async {
  GoogleFonts.config.allowRuntimeFetching = false;

  final messaging = _FakePushMessaging(initialMessage: initialMessage);
  final container = ProviderContainer(
    overrides: [
      pushMessagingServiceProvider.overrideWithValue(messaging),
      preferencesProvider.overrideWith(
        () => _FakePreferencesNotifier(
          PreferencesState(pushNotifications: pushNotifications),
        ),
      ),
      authProvider.overrideWith(_ControllableAuthNotifier.new),
      familyProvider.overrideWith(_SeededFamilyNotifier.new),
      transactionServiceProvider.overrideWithValue(
        _ImmediateTransactionService(),
      ),
      categoryServiceProvider.overrideWithValue(_FakeCategoryService()),
    ],
  );
  addTearDown(container.dispose);
  addTearDown(messaging.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const BudgetlyApp()),
  );
  await tester.pump();
  await tester.pump();
  return (container: container, messaging: messaging);
}

void main() {
  testWidgets(
    'cold-start tap is held until sign-in, then opens the transaction',
    (tester) async {
      final harness = await _pumpPushApp(
        tester,
        pushNotifications: true,
        initialMessage: const PushNotificationPayload(
          title: 'New expense in Sharma Family',
          body: '₹8,942 at Grocery Mart',
          data: {'type': 'EXPENSE_ALERT', 'transactionId': 'txn_001'},
        ),
      );

      // Still signed out: the tap waits in the pending-route provider.
      expect(
        harness.container.read(pendingPushRouteProvider),
        '/transaction/txn_001',
      );
      expect(find.byType(TransactionDetailScreen), findsNothing);

      (harness.container.read(authProvider.notifier)
              as _ControllableAuthNotifier)
          .authenticate();
      await tester.pumpAndSettle();

      expect(find.byType(TransactionDetailScreen), findsOneWidget);
      expect(find.text('Grocery Mart'), findsOneWidget);
      expect(harness.container.read(pendingPushRouteProvider), isNull);
    },
  );

  testWidgets('foreground alerts are suppressed when push is disabled', (
    tester,
  ) async {
    final harness = await _pumpPushApp(tester, pushNotifications: false);

    harness.messaging.foreground.add(
      const PushNotificationPayload(body: '₹8,942 at Grocery Mart'),
    );
    await tester.pump();

    expect(find.byType(SnackBar), findsNothing);
    expect(find.text('₹8,942 at Grocery Mart'), findsNothing);
  });

  testWidgets('foreground alerts are shown when push is enabled', (
    tester,
  ) async {
    final harness = await _pumpPushApp(tester, pushNotifications: true);

    harness.messaging.foreground.add(
      const PushNotificationPayload(body: '₹8,942 at Grocery Mart'),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('₹8,942 at Grocery Mart'), findsOneWidget);
  });
}
