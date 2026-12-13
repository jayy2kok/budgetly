import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:budgetly/data/device_service.dart';
import 'package:budgetly/providers/preferences_provider.dart';
import 'package:budgetly/providers/push_providers.dart';
import 'package:budgetly/services/push/push_messaging_service.dart';

class _FakePushMessaging implements PushMessagingService {
  _FakePushMessaging({this.token});

  String? token;

  /// When set, [getToken] waits for this future instead of returning [token]
  /// immediately, so a test can keep a fetch "in flight".
  Completer<String?>? pendingToken;

  final StreamController<String> refresh = StreamController.broadcast();
  final StreamController<PushNotificationPayload> opened =
      StreamController.broadcast();
  final StreamController<PushNotificationPayload> foreground =
      StreamController.broadcast();

  @override
  Future<String?> getToken() => pendingToken?.future ?? Future.value(token);

  @override
  Stream<String> get onTokenRefresh => refresh.stream;

  @override
  Stream<PushNotificationPayload> get onMessageOpened => opened.stream;

  @override
  Stream<PushNotificationPayload> get onForegroundMessage => foreground.stream;

  @override
  Future<PushNotificationPayload?> getInitialMessage() async => null;
}

class _FakeDeviceService implements DeviceService {
  final List<({String token, String platform})> registrations = [];
  final List<String> unregistered = [];
  bool failRegistration = false;

  @override
  Future<void> registerDevice({
    required String token,
    required String platform,
    String? deviceId,
  }) async {
    if (failRegistration) {
      throw StateError('registration failed');
    }
    registrations.add((token: token, platform: platform));
  }

  @override
  Future<void> unregisterDevice(String token) async {
    unregistered.add(token);
  }
}

/// In-memory preferences so tests control the Push Notifications toggle
/// without SharedPreferences.
class _FakePreferencesNotifier extends PreferencesNotifier {
  @override
  PreferencesState build() => const PreferencesState();

  @override
  Future<void> ensureLoaded() async {}

  void setPush(bool enabled) {
    state = state.copyWith(pushNotifications: enabled);
  }
}

void main() {
  late _FakePushMessaging messaging;
  late _FakeDeviceService devices;
  late _FakePreferencesNotifier preferences;
  late ProviderContainer container;

  PushController controller() =>
      container.read(pushControllerProvider.notifier);

  setUp(() {
    messaging = _FakePushMessaging(token: 'fcm-token-1');
    devices = _FakeDeviceService();
    preferences = _FakePreferencesNotifier();
    container = ProviderContainer(
      overrides: [
        pushMessagingServiceProvider.overrideWithValue(messaging),
        deviceServiceProvider.overrideWithValue(devices),
        preferencesProvider.overrideWith(() => preferences),
      ],
    );
    addTearDown(container.dispose);
    addTearDown(messaging.refresh.close);
    addTearDown(messaging.opened.close);
    addTearDown(messaging.foreground.close);
    // Initialise the preferences notifier so tests can toggle it before the
    // controller first reads it.
    container.read(preferencesProvider);
  });

  test('registers the token for the signed-in user', () async {
    await controller().registerForUser('user-1');

    expect(devices.registrations, hasLength(1));
    expect(devices.registrations.single.token, 'fcm-token-1');
    expect(devices.registrations.single.platform, isNotEmpty);
    expect(container.read(pushControllerProvider).registeredUserId, 'user-1');
  });

  test('does not register twice for the same user and token', () async {
    await controller().registerForUser('user-1');
    await controller().registerForUser('user-1');

    expect(devices.registrations, hasLength(1));
  });

  test('skips registration when no token is available', () async {
    messaging.token = null;

    await controller().registerForUser('user-1');

    expect(devices.registrations, isEmpty);
    expect(container.read(pushControllerProvider).isRegistered, isFalse);
  });

  test('unregisters the token on sign-out', () async {
    await controller().registerForUser('user-1');

    await controller().unregisterCurrentToken();

    expect(devices.unregistered, ['fcm-token-1']);
    expect(container.read(pushControllerProvider).isRegistered, isFalse);
  });

  test('sign-out without a registration is a no-op', () async {
    await controller().unregisterCurrentToken();

    expect(devices.unregistered, isEmpty);
  });

  test('re-registers when the provider rotates the token', () async {
    await controller().registerForUser('user-1');

    messaging.refresh.add('fcm-token-2');
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    expect(devices.registrations.map((r) => r.token),
        ['fcm-token-1', 'fcm-token-2']);
    expect(container.read(pushControllerProvider).token, 'fcm-token-2');
  });

  test('ignores token rotation before sign-in', () async {
    messaging.refresh.add('fcm-token-early');
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    expect(devices.registrations, isEmpty);
  });

  test('moves the token when another account signs in on the same device',
      () async {
    await controller().registerForUser('user-1');

    await controller().registerForUser('user-2');

    expect(devices.unregistered, ['fcm-token-1']);
    expect(devices.registrations, hasLength(2));
    expect(container.read(pushControllerProvider).registeredUserId, 'user-2');
  });

  test('a provider failure never escapes or claims registration', () async {
    devices.failRegistration = true;

    await controller().registerForUser('user-1');

    expect(container.read(pushControllerProvider).isRegistered, isFalse);
  });

  group('Push Notifications preference', () {
    test('suppresses registration while disabled', () async {
      preferences.setPush(false);

      await controller().registerForUser('user-1');

      expect(devices.registrations, isEmpty);
      expect(container.read(pushControllerProvider).isRegistered, isFalse);
    });

    test('turning push on registers the remembered user', () async {
      preferences.setPush(false);
      await controller().registerForUser('user-1');
      expect(devices.registrations, isEmpty);

      preferences.setPush(true);
      await controller().setPushEnabled(true);

      expect(devices.registrations.single.token, 'fcm-token-1');
      expect(
        container.read(pushControllerProvider).registeredUserId,
        'user-1',
      );
    });

    test('turning push off unregisters the current token', () async {
      await controller().registerForUser('user-1');

      await controller().setPushEnabled(false);

      expect(devices.unregistered, ['fcm-token-1']);
      expect(container.read(pushControllerProvider).isRegistered, isFalse);
    });

    test('ignores token rotation while disabled', () async {
      preferences.setPush(false);
      await controller().registerForUser('user-1');

      messaging.refresh.add('fcm-token-2');
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(devices.registrations, isEmpty);
    });

    test('enabling push with no signed-in user is a no-op', () async {
      preferences.setPush(false);

      await controller().setPushEnabled(true);

      expect(devices.registrations, isEmpty);
    });
  });

  group('cold start and in-flight token races', () {
    test('waits for the persisted preference before registering', () async {
      SharedPreferences.setMockInitialValues({
        PreferencesNotifier.pushNotificationsKey: false,
      });
      final coldMessaging = _FakePushMessaging(token: 'fcm-token-1');
      final coldDevices = _FakeDeviceService();
      final coldContainer = ProviderContainer(
        overrides: [
          pushMessagingServiceProvider.overrideWithValue(coldMessaging),
          deviceServiceProvider.overrideWithValue(coldDevices),
        ],
      );
      addTearDown(coldContainer.dispose);
      addTearDown(coldMessaging.refresh.close);
      addTearDown(coldMessaging.opened.close);
      addTearDown(coldMessaging.foreground.close);

      // Called before the async SharedPreferences read resolves: the
      // controller must await ensureLoaded() and honour the stored push-off
      // instead of acting on the provisional default-true state.
      await coldContainer
          .read(pushControllerProvider.notifier)
          .registerForUser('user-1');

      expect(coldDevices.registrations, isEmpty);
      expect(coldContainer.read(pushControllerProvider).isRegistered, isFalse);
    });

    test('sign-out during an in-flight token fetch cancels registration',
        () async {
      final completer = Completer<String?>();
      messaging.pendingToken = completer;

      final registering = controller().registerForUser('user-1');
      await Future<void>.delayed(Duration.zero);

      await controller().unregisterCurrentToken();
      completer.complete('late-token');
      await registering;

      expect(devices.registrations, isEmpty);
      expect(container.read(pushControllerProvider).isRegistered, isFalse);
    });

    test('turning push off during an in-flight token fetch cancels it',
        () async {
      final completer = Completer<String?>();
      messaging.pendingToken = completer;

      final registering = controller().registerForUser('user-1');
      await Future<void>.delayed(Duration.zero);

      preferences.setPush(false);
      completer.complete('late-token');
      await registering;

      expect(devices.registrations, isEmpty);
    });
  });
}
