import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as mui;
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/screens/education_history_list_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

Widget appWithApi(ApiClient api) => MultiProvider(
  providers: [
    Provider<ApiClient>.value(value: api),
    ChangeNotifierProvider(create: (_) => AuthState(api)),
  ],
  child: const mui.MaterialApp(home: EdHistoryListScreen()),
);

void main() {
  testWidgets('shows education history data returned by API', (tester) async {
    final api = ApiClient(
      client: MockClient(
        (_) async => http.Response(
          jsonEncode([
            {
              'id': 'e1',
              'education_title': 'High School',
              'school': 'SMAN 8 Bekasi',
              'description': 'Graduated',
              'started_at_year': 2022,
              'ended_at_year': 2025,
            },
          ]),
          200,
        ),
      ),
    );

    await tester.pumpWidget(appWithApi(api));
    await tester.pumpAndSettle();

    expect(find.text('High School'), findsOneWidget);
    expect(find.text('2022 - 2025'), findsOneWidget);
    expect(find.text('SMAN 8 Bekasi'), findsOneWidget);
  });

  testWidgets('shows empty state when API returns no records', (tester) async {
    final api = ApiClient(
      client: MockClient((_) async => http.Response('[]', 200)),
    );

    await tester.pumpWidget(appWithApi(api));
    await tester.pumpAndSettle();

    expect(find.text('No education history found.'), findsOneWidget);
  });

  testWidgets('shows error and retry action when API fails', (tester) async {
    final api = ApiClient(
      client: MockClient(
        (_) async => http.Response('{"detail":"Unavailable"}', 503),
      ),
    );

    await tester.pumpWidget(appWithApi(api));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Failed to load Education History:'),
      findsOneWidget,
    );
    expect(find.text('Retry'), findsOneWidget);
  });
}
