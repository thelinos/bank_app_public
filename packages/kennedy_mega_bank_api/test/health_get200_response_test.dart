import 'package:kennedy_mega_bank_api/kennedy_mega_bank_api.dart';
import 'package:test/test.dart';

void main() {
  final instance = HealthGet200Response.fromJson({
    'status': 'ok',
    'environment': 'development',
    'database': 'SQLite',
  });

  group(HealthGet200Response, () {
    test('parses the status property', () {
      expect(instance.status, 'ok');
    });

    test('parses the environment property', () {
      expect(instance.environment, 'development');
    });

    test('parses the database property', () {
      expect(instance.database, HealthGet200ResponseDatabaseEnum.sQLite);
    });
  });
}
