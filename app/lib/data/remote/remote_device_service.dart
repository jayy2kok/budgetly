import 'package:budgetly_api_client/budgetly_api_client.dart' as sdk;

import '../device_service.dart';
import 'api_client.dart';

/// Real API implementation of [DeviceService] backed by the OpenAPI-generated
/// [sdk.DevicesApi].
class RemoteDeviceService implements DeviceService {
  final sdk.DevicesApi _api = sdk.DevicesApi(
    ApiClient.instance.dio,
    sdk.standardSerializers,
  );

  @override
  Future<void> registerDevice({
    required String token,
    required String platform,
    String? deviceId,
  }) async {
    await _api.registerDevice(
      registerDeviceRequest: sdk.RegisterDeviceRequest((b) {
        b.token = token;
        b.platform = sdk.DevicePlatform.valueOf(platform.toUpperCase());
        if (deviceId != null) b.deviceId = deviceId;
      }),
    );
  }

  @override
  Future<void> unregisterDevice(String token) async {
    // The generated path template interpolates {token} unencoded, so encode it
    // for the path segment (as the previous raw _dio.delete call did).
    await _api.unregisterDevice(token: Uri.encodeComponent(token));
  }
}
