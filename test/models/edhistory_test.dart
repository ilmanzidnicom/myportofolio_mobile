import 'package:flutter_test/flutter_test.dart';
import 'package:myportofolio_mobile/models/edhistory.dart';

void main() {
  group('EdHistory JSON', () {
    test('deserializes integer years and server id', () {
      final history = EdHistory.fromJson({
        'id': 'e-1',
        'education_title': 'High School',
        'school': 'SMAN 8 Bekasi',
        'description': 'Studied science',
        'started_at_year': 2022,
        'ended_at_year': 2025,
      });

      expect(history.id, 'e-1');
      expect(history.startedAtYear, 2022);
      expect(history.endedAtYear, 2025);
    });

    test('supports ongoing education with null end year', () {
      final history = EdHistory.fromJson({
        'education_title': 'University',
        'school': 'Example University',
        'description': 'Currently studying',
        'started_at_year': 2025,
        'ended_at_year': null,
      });

      expect(history.endedAtYear, isNull);
    });

    test('does not serialize server-managed id', () {
      const history = EdHistory(
        id: 'server-id',
        educationTitle: 'High School',
        school: 'SMAN 8 Bekasi',
        description: 'Description',
        startedAtYear: 2022,
        endedAtYear: 2025,
      );

      expect(history.toJson(), {
        'education_title': 'High School',
        'school': 'SMAN 8 Bekasi',
        'description': 'Description',
        'started_at_year': 2022,
        'ended_at_year': 2025,
      });
      expect(history.toJson().containsKey('id'), isFalse);
    });
  });
}
