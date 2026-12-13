import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/device_service.dart';
import '../data/mock/noop_device_service.dart';
import '../data/remote/remote_device_service.dart';
import '../services/push/fcm_push_messaging_service.dart';
import '../services/push/push_messaging_service.dart';
import 'preferences_provider.dart';
import 'service_providers.dart';

/// Push transport backed by Firebase Cloud Messaging.
final pushMessagingServiceProvider = Provider<PushMessagingService>((ref) {
  return FcmPushMessagingService();
});

/// A notification-tap route held back until the user is signed in.
///
/// On a cold start from a terminated state the app lands on `/login`; the tap
/// target is stored here and consumed once auth becomes authenticated.
class PendingPushRoute extends Notifier<String?> {
  @override
  String? build() => null;

  void set(String? route) => state = route;

  /// Returns the pending route and clears it.
  String? take() {
    final route = state;
    state = null;
    return route;
  }
}

final pendingPushRouteProvider =
    NotifierProvider<PendingPushRoute, String?>(PendingPushRoute.new);

/// Device-token registration API.
final deviceServiceProvider = Provider<DeviceService>((ref) {
  return useRealApi ? RemoteDeviceService() : const NoopDeviceService();
});

/// What the app currently has registered with the backend.
class PushState {
  const PushState({this.token, this.registeredUserId});

  /// Provider registration token, or null before registration.
  final String? token;

  /// User the token is registered against, or null when not registered.
  final String? registeredUserId;

  bool get isRegistered => token != null && registeredUserId != null;
}

/// Keeps the signed-in user's device token in sync with auth lifecycle.
///
/// Registration and removal are best-effort: a provider or network failure is
/// logged and never blocks sign-in or sign-out.
class PushController extends Notifier<PushState> {
  StreamSubscription<String>? _refreshSub;
  String? _token;
  String? _userId;

  PushMessagingService get _messaging => ref.read(pushMessagingServiceProvider);
  DeviceService get _devices => ref.read(deviceServiceProvider);
  bool get _pushEnabled => ref.read(preferencesProvider).pushNotifications;

  @override
  PushState build() {
    _refreshSub = _messaging.onTokenRefresh.listen(_onTokenRefresh);
    ref.onDispose(() {
      _refreshSub?.cancel();
      _refreshSub = null;
    });
    return const PushState();
  }

  /// Obtains the token and registers it for [userId], unless the user has
  /// turned Push Notifications off (the signed-in user is still remembered so
  /// a later toggle-on can register immediately).
  ///
  /// Safe to call after every sign-in: a repeat call for the same user and
  /// token is a no-op.
  Future<void> registerForUser(String userId) =>
      _registerUser(userId, respectPreference: true);

  /// Applies the Settings "Push Notifications" toggle while signed in.
  ///
  /// Turning it off removes the current device token; turning it on registers
  /// the token for [userId] (or the last signed-in user) immediately, even if
  /// the persisted preference has not been written yet.
  Future<void> setPushEnabled(bool enabled, {String? userId}) async {
    if (!enabled) {
      await unregisterCurrentToken();
      return;
    }
    final id = userId ?? _userId;
    if (id == null) return;
    await _registerUser(id, respectPreference: false);
  }

  Future<void> _registerUser(
    String userId, {
    required bool respectPreference,
  }) async {
    final previousUserId = _userId;
    // Remember the signed-in user even while registration is suppressed, and
    // before awaiting the token so sign-out can cancel this registration.
    _userId = userId;

    if (respectPreference) {
      // The persisted toggle loads asynchronously; wait for it so a user who
      // turned push off earlier is not registered during the provisional
      // default-true window after a cold start.
      await ref.read(preferencesProvider.notifier).ensureLoaded();
      if (!_pushEnabled) return;
    }
    if (previousUserId == userId && _token != null && state.isRegistered) {
      return;
    }

    String? token;
    try {
      token = await _messaging.getToken();
    } catch (e) {
      debugPrint('Push token unavailable: $e');
      return;
    }
    if (token == null || token.isEmpty) return;

    // getToken() may span an OS permission prompt. If the user signed out or
    // turned push off while it was in flight, drop the late token.
    if (_userId != userId || !_pushEnabled) return;

    // Same device handed to another account: drop the previous owner first.
    if (previousUserId != null &&
        previousUserId != userId &&
        _token != null) {
      await _safeUnregister(_token!);
    }

    _token = token;
    await _register(token, userId);
  }

  /// Removes this device's token on sign-out, while the session is still
  /// valid. Idempotent: calling it again with no token does nothing.
  Future<void> unregisterCurrentToken() async {
    final token = _token;
    _token = null;
    _userId = null;
    state = const PushState();
    if (token != null) {
      await _safeUnregister(token);
    }
  }

  Future<void> _onTokenRefresh(String token) async {
    if (token.isEmpty) return;
    _token = token;
    final userId = _userId;
    if (userId == null) return; // No signed-in user yet — register on sign-in.
    await ref.read(preferencesProvider.notifier).ensureLoaded();
    if (!_pushEnabled) return; // Suppressed while the user has push off.
    await _register(token, userId);
  }

  Future<void> _register(String token, String userId) async {
    try {
      await _devices.registerDevice(
        token: token,
        platform: devicePlatformValue(),
      );
      state = PushState(token: token, registeredUserId: userId);
    } catch (e) {
      debugPrint('Push token registration failed: $e');
      state = PushState(token: token);
    }
  }

  Future<void> _safeUnregister(String token) async {
    try {
      await _devices.unregisterDevice(token);
    } catch (e) {
      debugPrint('Push token removal failed: $e');
    }
  }
}

final pushControllerProvider = NotifierProvider<PushController, PushState>(
  PushController.new,
);

/// Wire value for the backend's `DevicePlatform` enum.
String devicePlatformValue() {
  if (kIsWeb) return 'WEB';
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      return 'ANDROID';
    case TargetPlatform.iOS:
      return 'IOS';
    default:
      // Desktop dev builds; mobile is the supported target.
      return 'ANDROID';
  }
}
