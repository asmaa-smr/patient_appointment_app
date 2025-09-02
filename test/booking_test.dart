import 'package:flutter_test/flutter_test.dart';
import '../lib/services/mock_hive_service.dart';
import '../lib/models/appointment.dart';

void main() {
  test('Clear appointments empties the list', () {
    final service = MockHiveService();
    service.clearAppointments();
    expect(service.appointments.isEmpty, true);
  });

  test('Adding and clearing appointments works', () {
    final service = MockHiveService();
    service.addAppointment(Appointment(
      id: 'a4',
      doctorId: 'd2',
      patientName: 'David',
      start: DateTime.now(),
      durationMinutes: 30,
      status: AppointmentStatus.pending,
      createdAt: DateTime.now(),
    ));

    expect(service.appointments.length, 3);

    service.clearAppointments();
    expect(service.appointments.isEmpty, true);
  });
}
