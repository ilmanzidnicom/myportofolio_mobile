import 'package:flutter_test/flutter_test.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';

class FakeApiClient extends ApiClient {
  String? tokenToReturn = 'issued-token';
  ApiException? loginError;
  ApiException? logoutError;
  String? loggedOutToken;
  int logoutCalls = 0;

  @override
  Future<String> obtainToken(String username, String password) async {
    if (loginError != null) throw loginError!;
    return tokenToReturn!;
  }

  @override
  Future<void> logout({required String token}) async {
    logoutCalls++;
    loggedOutToken = token;
    if (logoutError != null) throw logoutError!;
  }
}

void main() {
  group('AuthState', () {
    test('starts logged out without an initial token', () {
      final auth = AuthState(FakeApiClient());
      expect(auth.token, isNull);
      expect(auth.isLoggedIn, isFalse);
    });

    test('accepts an initial token', () {
      final auth = AuthState(FakeApiClient(), initialToken: 'existing');
      expect(auth.token, 'existing');
      expect(auth.isLoggedIn, isTrue);
    });

    test('login stores token and notifies listeners', () async {
      final auth = AuthState(FakeApiClient());
      var notifications = 0;
      auth.addListener(() => notifications++);

      await auth.login('user', 'password');

      expect(auth.token, 'issued-token');
      expect(auth.isLoggedIn, isTrue);
      expect(notifications, 1);
    });

    test('failed login leaves token unchanged and does not notify', () async {
      final api = FakeApiClient()..loginError = const ApiException(400, 'bad');
      final auth = AuthState(api);
      var notifications = 0;
      auth.addListener(() => notifications++);

      await expectLater(
        auth.login('user', 'wrong'),
        throwsA(isA<ApiException>()),
      );

      expect(auth.token, isNull);
      expect(notifications, 0);
    });

    test('logout calls API and clears token', () async {
      final api = FakeApiClient();
      final auth = AuthState(api, initialToken: 'active');
      var notifications = 0;
      auth.addListener(() => notifications++);

      await auth.logout();

      expect(api.logoutCalls, 1);
      expect(api.loggedOutToken, 'active');
      expect(auth.token, isNull);
      expect(auth.isLoggedIn, isFalse);
      expect(notifications, 1);
    });

    test('logout clears local session even if API fails', () async {
      final api = FakeApiClient()
        ..logoutError = const ApiException(500, 'server error');
      final auth = AuthState(api, initialToken: 'active');
      var notifications = 0;
      auth.addListener(() => notifications++);

      await auth.logout();

      expect(auth.token, isNull);
      expect(notifications, 1);
    });

    test('logout without a token does not call API', () async {
      final api = FakeApiClient();
      final auth = AuthState(api);

      await auth.logout();

      expect(api.logoutCalls, 0);
    });
  });
}
