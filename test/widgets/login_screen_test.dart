import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:material_ui/material_ui.dart' as mui;
import 'package:myportofolio_mobile/screens/login_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

class LoginApiClient extends ApiClient {
  ApiException? error;

  @override
  Future<String> obtainToken(String username, String password) async {
    if (error != null) throw error!;
    return 'test-token';
  }
}

Widget buildTestApp(LoginApiClient api) {
  return MultiProvider(
    providers: [
      Provider<ApiClient>.value(value: api),
      ChangeNotifierProvider<AuthState>(create: (_) => AuthState(api)),
    ],
    child: const mui.MaterialApp(home: LoginHost()),
  );
}

class LoginHost extends StatelessWidget {
  const LoginHost({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => Scaffold(
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<bool>(builder: (_) => const LoginScreen()),
            ),
            child: const Text('Open login'),
          ),
        ),
      ),
    );
  }
}

void main() {
  testWidgets('validates empty username and password', (tester) async {
    await tester.pumpWidget(buildTestApp(LoginApiClient()));
    await tester.tap(find.text('Open login'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Username cannot be empty!'), findsOneWidget);
    expect(find.text('Password cannot be empty!'), findsOneWidget);
  });

  testWidgets('successful login returns to previous page', (tester) async {
    await tester.pumpWidget(buildTestApp(LoginApiClient()));
    await tester.tap(find.text('Open login'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'tester');
    await tester.enterText(find.byType(TextFormField).at(1), 'password');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Open login'), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);
  });

  testWidgets('failed login displays HTTP status code', (tester) async {
    final api = LoginApiClient()
      ..error = const ApiException(401, 'Unauthorized');
    await tester.pumpWidget(buildTestApp(api));
    await tester.tap(find.text('Open login'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'tester');
    await tester.enterText(find.byType(TextFormField).at(1), 'wrong');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Login failed. Status code: 401'), findsOneWidget);
  });
}
