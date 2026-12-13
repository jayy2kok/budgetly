import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:budgetly/config/budgetly_colors.dart';
import 'package:budgetly/data/device_service.dart';
import 'package:budgetly/data/mock/sample_data.dart';
import 'package:budgetly/models/family_member.dart';
import 'package:budgetly/models/user.dart';
import 'package:budgetly/providers/auth_provider.dart';
import 'package:budgetly/providers/backend_base_url_provider.dart';
import 'package:budgetly/providers/family_provider.dart';
import 'package:budgetly/providers/preferences_provider.dart';
import 'package:budgetly/providers/push_providers.dart';
import 'package:budgetly/providers/sms_provider.dart';
import 'package:budgetly/screens/settings/settings_screen.dart';
import 'package:budgetly/services/push/push_messaging_service.dart';

// ── Fakes ─────────────────────────────────────────────────────────

class _FakeAuthNotifier extends AuthNotifier {
  _FakeAuthNotifier(this._user);

  final User? _user;

  @override
  AuthState build() => AuthState(
    status: _user == null
        ? AuthStatus.unauthenticated
        : AuthStatus.authenticated,
    user: _user,
  );
}

class _FakeFamilyNotifier extends FamilyNotifier {
  _FakeFamilyNotifier(this._state);

  final FamilyState _state;

  /// Updates requested through the notifier (e.g. the expense-alert toggle).
  final List<Map<String, dynamic>> settingsUpdates = [];

  @override
  FamilyState build() => _state;

  @override
  Future<void> updateSettings(Map<String, dynamic> updates) async {
    settingsUpdates.add(updates);
  }
}

class _FakeSmsNotifier extends SmsNotifier {
  _FakeSmsNotifier(this._state);

  final SmsState _state;

  @override
  SmsState build() => _state;
}

class _FakeBackendBaseUrlNotifier extends BackendBaseUrlNotifier {
  @override
  BackendBaseUrlState build() => const BackendBaseUrlState(
        baseUrl: 'http://192.168.31.50:8080/api/v1',
        isCustom: false,
      );
}

class _FakePushMessaging implements PushMessagingService {
  _FakePushMessaging({this.token});

  final String? token;

  @override
  Future<String?> getToken() async => token;

  @override
  Stream<String> get onTokenRefresh => const Stream.empty();

  @override
  Stream<PushNotificationPayload> get onMessageOpened => const Stream.empty();

  @override
  Stream<PushNotificationPayload> get onForegroundMessage =>
      const Stream.empty();

  @override
  Future<PushNotificationPayload?> getInitialMessage() async => null;
}

class _RecordingDeviceService implements DeviceService {
  final List<String> registrations = [];
  final List<String> unregistered = [];

  @override
  Future<void> registerDevice({
    required String token,
    required String platform,
    String? deviceId,
  }) async {
    registrations.add(token);
  }

  @override
  Future<void> unregisterDevice(String token) async {
    unregistered.add(token);
  }
}

// ── Test rig ──────────────────────────────────────────────────────

late ProviderContainer container;

Future<void> pumpApp(
  WidgetTester tester, {
  List<FamilyMember>? members,
  PushMessagingService? pushMessaging,
  DeviceService? deviceService,
}) async {
  GoogleFonts.config.allowRuntimeFetching = false;

  // The settings screen is a tall CustomScrollView; give the test a tall
  // surface so every sliver (including NOTIFICATIONS and ABOUT) is built.
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  container = ProviderContainer(
    overrides: [
      authProvider.overrideWith(() => _FakeAuthNotifier(SampleData.user1)),
      familyProvider.overrideWith(
        () => _FakeFamilyNotifier(
          FamilyState(
            currentFamily: SampleData.familyGroup,
            members: members ?? SampleData.members,
            isLoading: false,
          ),
        ),
      ),
      smsProvider.overrideWith(
        () => _FakeSmsNotifier(
          SmsState(
            smsPermissionGranted: false,
            backgroundServiceEnabled: true,
            cachedPatternCount: 142,
            lastSyncTime: DateTime.utc(2026, 11, 10, 9),
          ),
        ),
      ),
      // Deterministic base URL for the DEVELOPER row (no SharedPreferences).
      backendBaseUrlProvider.overrideWith(
        () => _FakeBackendBaseUrlNotifier(),
      ),
      if (pushMessaging != null)
        pushMessagingServiceProvider.overrideWithValue(pushMessaging),
      if (deviceService != null)
        deviceServiceProvider.overrideWithValue(deviceService),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: ThemeData(extensions: [BudgetlyColors.dark]),
        home: const SettingsScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// The switches render in tree order:
/// 0 = Background Service (SMS & Parsing), 1 = Push, 2 = Alerts.
List<Switch> switches(WidgetTester tester) =>
    tester.widgetList<Switch>(find.byType(Switch)).toList();

/// The [_SettingsRow] (a `GestureDetector`) wrapping `label`.
Finder rowOf(String label) => find
    .ancestor(of: find.text(label), matching: find.byType(GestureDetector))
    .first;

// ── Tests ─────────────────────────────────────────────────────────

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('notification toggles are real preferences', () {
    testWidgets('reflect persisted values on launch', (tester) async {
      SharedPreferences.setMockInitialValues({
        PreferencesNotifier.pushNotificationsKey: true,
        PreferencesNotifier.budgetAlertsKey: false,
      });
      await pumpApp(tester);

      final values = switches(tester);
      expect(values, hasLength(3));
      expect(values[1].value, isTrue); // Push Notifications
      expect(values[2].value, isFalse); // Budget Alerts restored
    });

    testWidgets('toggling updates the provider and persists', (tester) async {
      await pumpApp(tester);

      expect(switches(tester)[2].value, isTrue); // Budget Alerts default on

      await tester.tap(find.byType(Switch).at(2));
      await tester.pumpAndSettle();

      expect(container.read(preferencesProvider).budgetAlerts, isFalse);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool(PreferencesNotifier.budgetAlertsKey), isFalse);

      // Admins also flip the family-wide setting the backend uses to gate
      // expense-alert pushes.
      final familyNotifier =
          container.read(familyProvider.notifier) as _FakeFamilyNotifier;
      expect(
        familyNotifier.settingsUpdates,
        [
          {'expenseAlertsEnabled': false},
        ],
      );

      // The switch reflects the new persisted value, not a transient copy.
      expect(switches(tester)[2].value, isFalse);
    });

    testWidgets('defaults match the previous display (on/on)', (
      tester,
    ) async {
      await pumpApp(tester);

      final values = switches(tester);
      expect(values[1].value, isTrue); // Push Notifications
      expect(values[2].value, isTrue); // Budget Alerts
    });
  });

  group('Background Service toggle stays wired', () {
    testWidgets('toggling it flips smsProvider state', (tester) async {
      await pumpApp(tester);

      expect(container.read(smsProvider).backgroundServiceEnabled, isTrue);

      await tester.tap(find.byType(Switch).first);
      await tester.pumpAndSettle();

      expect(container.read(smsProvider).backgroundServiceEnabled, isFalse);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool('background_sms_service_enabled'), isFalse);
    });
  });

  group('non-functional rows no longer look tappable', () {
    for (final label in [
      'Currency',
      'Language',
      'Permissions',
      'Version',
      'Privacy Policy',
      'Terms of Service',
    ]) {
      testWidgets('"$label" has no tap handler and no chevron', (tester) async {
        await pumpApp(tester);

        final row = rowOf(label);
        expect(
          tester.widget<GestureDetector>(row).onTap,
          isNull,
          reason: '"$label" should be informational, not tappable',
        );
        expect(
          find.descendant(of: row, matching: find.byIcon(Icons.chevron_right)),
          findsNothing,
          reason: '"$label" should not render a navigation chevron',
        );
      });
    }

    testWidgets('tapping a disabled row does nothing', (tester) async {
      await pumpApp(tester);

      await tester.tap(find.text('Currency'));
      await tester.pumpAndSettle();

      // Still on the settings screen — no navigation, no dialog.
      expect(find.text('Settings'), findsOneWidget);
    });

    testWidgets('wired rows keep their chevron', (tester) async {
      await pumpApp(tester);

      for (final label in [
        'Appearance',
        'Message Inbox',
        'Family Members',
        'Join Family',
        'Backend URL',
      ]) {
        final row = rowOf(label);
        expect(
          tester.widget<GestureDetector>(row).onTap,
          isNotNull,
          reason: '"$label" should be tappable',
        );
        expect(
          find.descendant(of: row, matching: find.byIcon(Icons.chevron_right)),
          findsOneWidget,
          reason: '"$label" should render a navigation chevron',
        );
      }
    });
  });

  group('family member count is singular-aware', () {
    testWidgets('single-member family renders "1 member"', (tester) async {
      await pumpApp(tester, members: [SampleData.members.first]);

      expect(find.text('1 member'), findsOneWidget);
      expect(find.text('1 members'), findsNothing);
    });

    testWidgets('multi-member family renders "N members"', (tester) async {
      await pumpApp(tester);

      expect(find.text('3 members'), findsOneWidget);
    });
  });

  group('Push Notifications toggle manages device registration', () {
    testWidgets('turning it off unregisters the current token', (tester) async {
      final messaging = _FakePushMessaging(token: 'fcm-token');
      final devices = _RecordingDeviceService();
      await pumpApp(
        tester,
        pushMessaging: messaging,
        deviceService: devices,
      );

      await container
          .read(pushControllerProvider.notifier)
          .registerForUser(SampleData.user1.id);
      expect(devices.registrations, ['fcm-token']);

      await tester.tap(find.byType(Switch).at(1));
      await tester.pumpAndSettle();

      expect(container.read(preferencesProvider).pushNotifications, isFalse);
      expect(devices.unregistered, ['fcm-token']);
      expect(switches(tester)[1].value, isFalse);
    });

    testWidgets('turning it on registers the current user', (tester) async {
      SharedPreferences.setMockInitialValues({
        PreferencesNotifier.pushNotificationsKey: false,
      });
      final messaging = _FakePushMessaging(token: 'fcm-token');
      final devices = _RecordingDeviceService();
      await pumpApp(
        tester,
        pushMessaging: messaging,
        deviceService: devices,
      );

      expect(switches(tester)[1].value, isFalse);

      await tester.tap(find.byType(Switch).at(1));
      await tester.pumpAndSettle();

      expect(container.read(preferencesProvider).pushNotifications, isTrue);
      expect(devices.registrations, ['fcm-token']);
      expect(
        container.read(pushControllerProvider).registeredUserId,
        SampleData.user1.id,
      );
    });
  });
}
