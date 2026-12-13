import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';


/// tests for DevicesApi
void main() {
  final instance = BudgetlyApiClient().getDevicesApi();

  group(DevicesApi, () {
    // Register (or refresh) a push-notification token for the caller
    //
    // Upserts a device token against the authenticated user. Registering the same token again refreshes its platform and last-seen time, so clients may call this on every sign-in without creating duplicates. 
    //
    //Future registerDevice(RegisterDeviceRequest registerDeviceRequest) async
    test('test registerDevice', () async {
      // TODO
    });

    // Remove a push token (call on sign-out)
    //
    //Future unregisterDevice(String token) async
    test('test unregisterDevice', () async {
      // TODO
    });

  });
}
