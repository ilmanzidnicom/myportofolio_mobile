import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as mui;
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/screens/project_list_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

Widget appWithApi(ApiClient api) => MultiProvider(
  providers: [
    Provider<ApiClient>.value(value: api),
    ChangeNotifierProvider(create: (_) => AuthState(api)),
  ],
  child: const mui.MaterialApp(home: ProjectListScreen()),
);

void main() {
  testWidgets('shows project data returned by API', (tester) async {
    final api = ApiClient(
      client: MockClient(
        (_) async => http.Response(
          jsonEncode([
            {
              'id': '1',
              'title': 'Portfolio app',
              'description': 'A sample project',
              'tech_stack': 'Flutter',
              'project_url': '',
            },
          ]),
          200,
        ),
      ),
    );

    await tester.pumpWidget(appWithApi(api));
    await tester.pumpAndSettle();

    expect(find.text('Portfolio app'), findsOneWidget);
    expect(find.text('Flutter'), findsOneWidget);
    expect(find.text('A sample project'), findsOneWidget);
  });

  testWidgets('shows empty state when API returns no projects', (tester) async {
    final api = ApiClient(
      client: MockClient((_) async => http.Response('[]', 200)),
    );

    await tester.pumpWidget(appWithApi(api));
    await tester.pumpAndSettle();

    expect(find.text('No projects found.'), findsOneWidget);
  });

  testWidgets('shows error and retry action when API fails', (tester) async {
    final api = ApiClient(
      client: MockClient(
        (_) async => http.Response('{"detail":"Unavailable"}', 503),
      ),
    );

    await tester.pumpWidget(appWithApi(api));
    await tester.pumpAndSettle();

    expect(find.textContaining('Failed to load projects:'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
}
