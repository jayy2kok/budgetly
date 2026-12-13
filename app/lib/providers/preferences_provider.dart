import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// User notification preferences, persisted locally with SharedPreferences.
///
/// These are the Settings screen's notification toggles. Values survive app
/// restarts, mirroring how the SMS background-service toggle is persisted in
/// [SmsNotifier].
class PreferencesState {
  final bool pushNotifications;
  final bool budgetAlerts;

  const PreferencesState({
    this.pushNotifications = true,
    this.budgetAlerts = true,
  });

  PreferencesState copyWith({
    bool? pushNotifications,
    bool? budgetAlerts,
  }) {
    return PreferencesState(
      pushNotifications: pushNotifications ?? this.pushNotifications,
      budgetAlerts: budgetAlerts ?? this.budgetAlerts,
    );
  }
}

class PreferencesNotifier extends Notifier<PreferencesState> {
  /// SharedPreferences keys for each toggle.
  static const String pushNotificationsKey = 'notifications_push_enabled';
  static const String budgetAlertsKey = 'notifications_budget_alerts_enabled';

  /// The in-flight (or completed) initial load, so callers that must not read
  /// the provisional defaults (e.g. push registration) can await it.
  Future<void>? _loadFuture;

  /// Set once the user has changed a value while [_load] was still pending, so
  /// a late load result cannot overwrite the explicit choice.
  bool _pushNotificationsTouched = false;
  bool _budgetAlertsTouched = false;

  @override
  PreferencesState build() {
    _loadFuture ??= _load();
    return const PreferencesState();
  }

  /// Completes once persisted preferences have been applied to [state].
  ///
  /// Idempotent: callers get the same future as [build]'s initial load, so
  /// awaiting it never triggers a second read.
  Future<void> ensureLoaded() => _loadFuture ??= _load();

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final storedPushNotifications = prefs.getBool(pushNotificationsKey) ?? true;
    final storedBudgetAlerts = prefs.getBool(budgetAlertsKey) ?? true;
    state = PreferencesState(
      pushNotifications: _pushNotificationsTouched
          ? state.pushNotifications
          : storedPushNotifications,
      budgetAlerts: _budgetAlertsTouched ? state.budgetAlerts : storedBudgetAlerts,
    );
  }

  Future<void> setPushNotifications(bool enabled) async {
    _pushNotificationsTouched = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(pushNotificationsKey, enabled);
    state = state.copyWith(pushNotifications: enabled);
  }

  Future<void> setBudgetAlerts(bool enabled) async {
    _budgetAlertsTouched = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(budgetAlertsKey, enabled);
    state = state.copyWith(budgetAlerts: enabled);
  }
}

final preferencesProvider =
    NotifierProvider<PreferencesNotifier, PreferencesState>(
      PreferencesNotifier.new,
    );
