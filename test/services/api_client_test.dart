import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/edhistory.dart';
import 'package:myportofolio_mobile/models/project.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  const baseUrl = 'https://api.example.test';

  group('ApiClient', () {
    test('GET projects parses list and sends Accept header', () async {
      final client = ApiClient(
        baseUrl: baseUrl,
        client: MockClient((request) async {
          expect(request.method, 'GET');
          expect(request.url.toString(), '$baseUrl/api/v1/projects/');
          expect(request.headers['accept'], 'application/json');
          return http.Response(
            jsonEncode([
              {
                'id': '1',
                'title': 'App',
                'description': 'Description',
                'tech_stack': 'Flutter',
                'project_url': 'https://example.test',
              },
            ]),
            200,
          );
        }),
      );

      final projects = await client.getProjects();
      expect(projects, hasLength(1));
      expect(projects.single, isA<Project>());
      expect(projects.single.title, 'App');
    });

    test('POST project sends token, JSON body and parses response', () async {
      final client = ApiClient(
        baseUrl: baseUrl,
        client: MockClient((request) async {
          expect(request.method, 'POST');
          expect(request.url.toString(), '$baseUrl/api/v1/projects/');
          expect(request.headers['authorization'], 'Token abc123');
          expect(request.headers['accept'], 'application/json');
          expect(
            request.headers['content-type'],
            'application/json; charset=UTF-8',
          );
          expect(jsonDecode(request.body)['title'], 'App');
          return http.Response(
            jsonEncode({
              'id': 'new-id',
              'title': 'App',
              'description': 'Description',
              'tech_stack': 'Flutter',
              'project_url': '',
            }),
            201,
          );
        }),
      );

      final result = await client.createProject(
        const Project(
          title: 'App',
          description: 'Description',
          techStack: 'Flutter',
          projectUrl: '',
        ),
        token: 'abc123',
      );
      expect(result.id, 'new-id');
    });

    test('GET education history parses list', () async {
      final client = ApiClient(
        baseUrl: baseUrl,
        client: MockClient((request) async {
          expect(request.method, 'GET');
          expect(request.url.toString(), '$baseUrl/api/v1/edhistory/');
          return http.Response(
            jsonEncode([
              {
                'id': 'e1',
                'education_title': 'High School',
                'school': 'SMAN 8 Bekasi',
                'description': 'Description',
                'started_at_year': 2022,
                'ended_at_year': null,
              },
            ]),
            200,
          );
        }),
      );

      final result = await client.getEdHistory();
      expect(result, hasLength(1));
      expect(result.single, isA<EdHistory>());
      expect(result.single.endedAtYear, isNull);
    });

    test('POST education history sends token and serializes years', () async {
      final client = ApiClient(
        baseUrl: baseUrl,
        client: MockClient((request) async {
          expect(request.method, 'POST');
          expect(request.url.toString(), '$baseUrl/api/v1/edhistory/');
          expect(request.headers['authorization'], 'Token secret');
          expect(jsonDecode(request.body)['started_at_year'], 2022);
          return http.Response(
            jsonEncode({
              'id': 'e2',
              'education_title': 'High School',
              'school': 'SMAN 8 Bekasi',
              'description': 'Description',
              'started_at_year': 2022,
              'ended_at_year': 2025,
            }),
            201,
          );
        }),
      );

      final result = await client.createEdHistory(
        const EdHistory(
          educationTitle: 'High School',
          school: 'SMAN 8 Bekasi',
          description: 'Description',
          startedAtYear: 2022,
          endedAtYear: 2025,
        ),
        token: 'secret',
      );
      expect(result.id, 'e2');
      expect(result.endedAtYear, 2025);
    });

    test('token endpoint sends credentials and returns token', () async {
      final client = ApiClient(
        baseUrl: baseUrl,
        client: MockClient((request) async {
          expect(request.method, 'POST');
          expect(request.url.toString(), '$baseUrl/api/v1/auth/token/');
          expect(jsonDecode(request.body), {
            'username': 'tester',
            'password': 'password',
          });
          return http.Response(jsonEncode({'token': 'token-value'}), 200);
        }),
      );

      expect(await client.obtainToken('tester', 'password'), 'token-value');
    });

    test('logout sends authorization token', () async {
      final client = ApiClient(
        baseUrl: baseUrl,
        client: MockClient((request) async {
          expect(request.method, 'POST');
          expect(request.url.toString(), '$baseUrl/api/v1/auth/logout/');
          expect(request.headers['authorization'], 'Token token-value');
          return http.Response('', 204);
        }),
      );

      await expectLater(client.logout(token: 'token-value'), completes);
    });

    test(
      'throws ApiException with status and response body for HTTP errors',
      () async {
        final client = ApiClient(
          baseUrl: baseUrl,
          client: MockClient(
            (_) async => http.Response('{"detail":"Forbidden"}', 403),
          ),
        );

        await expectLater(
          client.getProjects(),
          throwsA(
            isA<ApiException>()
                .having((e) => e.statusCode, 'statusCode', 403)
                .having((e) => e.message, 'message', '{"detail":"Forbidden"}'),
          ),
        );
      },
    );
  });
}
