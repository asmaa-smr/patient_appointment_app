import 'package:flutter_test/flutter_test.dart';
import '../lib/services/mock_hive_service.dart';
import '../lib/models/doctor.dart';

void main() {
  test('Doctors list should not be empty', () {
    final service = MockHiveService();
    expect(service.getAllDoctors().isNotEmpty, true);
  });

  test('First doctor should have name "Dr. Alice"', () {
    final service = MockHiveService();
    expect(service.getAllDoctors().first.name, 'Dr. Alice');
  });
}

