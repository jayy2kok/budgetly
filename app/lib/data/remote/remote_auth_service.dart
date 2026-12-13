import 'package:budgetly_api_client/budgetly_api_client.dart' as sdk;
import '../../models/user.dart';
import '../auth_service.dart';
import 'api_client.dart';

/// Real API implementation of [AuthService] backed by the OpenAPI-generated
/// [sdk.AuthApi].
///
/// The generated API is built over the app's shared [ApiClient.dio], so the
/// Authorization-header interceptor, 401 auto-refresh and runtime base URL all
/// keep applying to these calls.
class RemoteAuthService implements AuthService {
  final sdk.AuthApi _api =
      sdk.AuthApi(ApiClient.instance.dio, sdk.standardSerializers);

  @override
  Future<({User user, String accessToken, String refreshToken})>
      signInWithGoogle(String idToken) async {
    final data =
        (await _api.googleSignIn(
          googleSignInRequest: sdk.GoogleSignInRequest((b) => b.idToken = idToken),
        )).data!;
    final accessToken = data.accessToken!;
    final refreshToken = data.refreshToken!;

    // Store tokens in the API client for future requests
    ApiClient.instance.setTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );

    return (
      user: _toDomainUser(data.user!),
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  @override
  Future<({String accessToken, String refreshToken})> refreshToken(
      String refreshToken) async {
    final data =
        (await _api.refreshToken(
          refreshTokenRequest:
              sdk.RefreshTokenRequest((b) => b.refreshToken = refreshToken),
        )).data!;
    final newAccess = data.accessToken!;
    final newRefresh = data.refreshToken!;

    ApiClient.instance.setTokens(
      accessToken: newAccess,
      refreshToken: newRefresh,
    );

    return (accessToken: newAccess, refreshToken: newRefresh);
  }

  @override
  Future<User> getCurrentUser() async {
    return _toDomainUser((await _api.getCurrentUser()).data!);
  }

  /// Maps the OpenAPI-generated [sdk.User] onto the app's [User] model.
  User _toDomainUser(sdk.User u) => User(
        id: u.id!,
        googleId: u.googleId!,
        displayName: u.displayName!,
        email: u.email!,
        avatarUrl: u.avatarUrl,
        createdAt: u.createdAt!,
      );
}