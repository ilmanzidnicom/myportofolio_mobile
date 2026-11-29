import 'package:flutter_test/flutter_test.dart';
import 'package:myportofolio_mobile/models/project.dart';

void main() {
  group('Project JSON', () {
    test('deserializes snake_case fields and optional id', () {
      final project = Project.fromJson({
        'id': 'p-1',
        'title': 'Portfolio',
        'description': 'A portfolio app',
        'tech_stack': 'Flutter, Django',
        'project_url': 'https://example.com',
        'project_image_url': 'https://example.com/image.png',
      });

      expect(project.id, 'p-1');
      expect(project.title, 'Portfolio');
      expect(project.techStack, 'Flutter, Django');
      expect(project.projectUrl, 'https://example.com');
      expect(project.projectImageUrl, 'https://example.com/image.png');
    });

    test('defaults missing project_image_url to empty string', () {
      final project = Project.fromJson({
        'title': 'Portfolio',
        'description': 'A portfolio app',
        'tech_stack': 'Flutter',
        'project_url': '',
      });

      expect(project.projectImageUrl, '');
    });

    test('does not serialize server-managed id', () {
      const project = Project(
        id: 'server-id',
        title: 'Portfolio',
        description: 'Description',
        techStack: 'Flutter',
        projectUrl: 'https://example.com',
      );

      expect(project.toJson(), {
        'title': 'Portfolio',
        'description': 'Description',
        'tech_stack': 'Flutter',
        'project_url': 'https://example.com',
        'project_image_url': '',
      });
      expect(project.toJson().containsKey('id'), isFalse);
    });
  });
}
