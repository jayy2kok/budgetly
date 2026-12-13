import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';


/// tests for AuthApi
void main() {
  final instance = BudgetlyApiClient().getAuthApi();

  group(AuthApi, () {
    // Get current user profile
    //
    //Future<User> getCurrentUser() async
    test('test getCurrentUser', () async {
      // TODO
    });

    // Exchange Google ID token for app JWT
    //
    //Future<AuthResponse> googleSignIn(GoogleSignInRequest googleSignInRequest) async
    test('test googleSignIn', () async {
      // TODO
    });

    // Refresh JWT token
    //
    //Future<AuthResponse> refreshToken(RefreshTokenRequest refreshTokenRequest) async
    test('test refreshToken', () async {
      // TODO
    });

  });
}
