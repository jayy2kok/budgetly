import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import 'push_messaging_service.dart';

/// Builds a [PushNotificationPayload] from an FCM data map plus the optional
/// visible notification title/body.
///
/// Pure mapping so the payload contract is unit-testable without Firebase's
/// native channels; non-string values (backend numbers, booleans) are coerced
/// to strings like the wire format expects.
PushNotificationPayload payloadFromRemoteMessageData(
  Map<String, dynamic> data, {
  String? title,
  String? body,
}) {
  return PushNotificationPayload(
    title: title,
    body: body,
    data: {
      for (final entry in data.entries)
        if (entry.value != null) entry.key: entry.value.toString(),
    },
  );
}

/// Mapping for callers that already hold the FCM string map.
PushNotificationPayload payloadFromRaw(
  Map<String, String> data, {
  String? title,
  String? body,
}) {
  return PushNotificationPayload(title: title, body: body, data: data);
}

/// Initialises Firebase; injectable so tests can simulate a missing project.
typedef FirebaseInitializer = Future<void> Function();

Future<void> _initializeDefaultFirebase() async {
  // Repeated calls reuse the default app and are safe.
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp();
  }
}

/// Push transport backed by `firebase_messaging`.
///
/// Firebase is initialised lazily on first use. When no Firebase project is
/// configured (no `google-services.json` in CI/dev builds) initialisation
/// fails; every method then degrades to a no-op instead of throwing, so the
/// app keeps working with push disabled.
class FcmPushMessagingService implements PushMessagingService {
  FcmPushMessagingService({
    FirebaseInitializer? initializeFirebase,
    FirebaseMessaging Function()? messagingFactory,
  })  : _initializeFirebase = initializeFirebase ?? _initializeDefaultFirebase,
        _messagingFactory = messagingFactory;

  final FirebaseInitializer _initializeFirebase;
  final FirebaseMessaging Function()? _messagingFactory;

  Future<FirebaseMessaging?>? _client;

  Future<FirebaseMessaging?> _clientOrNull() =>
      _client ??= _initializeClient();

  Future<FirebaseMessaging?> _initializeClient() async {
    try {
      await _initializeFirebase();
      return _messagingFactory?.call() ?? FirebaseMessaging.instance;
    } catch (e) {
      debugPrint('Firebase Messaging unavailable: $e');
      return null;
    }
  }

  @override
  Future<String?> getToken() async {
    final client = await _clientOrNull();
    if (client == null) return null;
    try {
      // Best-effort: the OS prompt may be denied and the token still exists.
      await client.requestPermission();
      // The backend sends through FCM HTTP v1 `message.token`, which requires
      // the registration token — the newer FID API is not a drop-in for it.
      // ignore: deprecated_member_use
      return await client.getToken();
    } catch (e) {
      debugPrint('FCM token unavailable: $e');
      return null;
    }
  }

  @override
  Stream<String> get onTokenRefresh async* {
    final client = await _clientOrNull();
    if (client == null) return;
    // ignore: deprecated_member_use
    yield* client.onTokenRefresh;
  }

  @override
  Stream<PushNotificationPayload> get onMessageOpened async* {
    final client = await _clientOrNull();
    if (client == null) return;
    yield* FirebaseMessaging.onMessageOpenedApp.map(_payloadFromMessage);
  }

  @override
  Stream<PushNotificationPayload> get onForegroundMessage async* {
    final client = await _clientOrNull();
    if (client == null) return;
    yield* FirebaseMessaging.onMessage.map(_payloadFromMessage);
  }

  @override
  Future<PushNotificationPayload?> getInitialMessage() async {
    final client = await _clientOrNull();
    if (client == null) return null;
    try {
      final message = await client.getInitialMessage();
      return message == null ? null : _payloadFromMessage(message);
    } catch (e) {
      debugPrint('FCM initial message unavailable: $e');
      return null;
    }
  }

  PushNotificationPayload _payloadFromMessage(RemoteMessage message) =>
      payloadFromRemoteMessageData(
        message.data,
        title: message.notification?.title,
        body: message.notification?.body,
      );
}
