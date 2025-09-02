import 'package:flutter_test/flutter_test.dart';
import '../lib/services/mock_hive_service.dart';
import '../lib/models/appointment.dart';

void main() {
  test('Add appointment increases list length', () {
    final service = MockHiveService();
    final initialLength = service.appointments.length;

    service.addAppointment(Appointment(
      id: 'a3',
      doctorId: 'd1',
      patientName: 'Charlie',
      start: DateTime.now().add(const Duration(hours: 2)),
      durationMinutes: 30,
      status: AppointmentStatus.pending,
      createdAt: DateTime.now(),
    ));

    expect(service.appointments.length, initialLength + 1);
  });

  test('Get appointments by doctor returns correct doctorId', () {
    final service = MockHiveService();
    final doctorAppointments = service.getAppointmentsByDoctor('d1');
    expect(doctorAppointments.every((a) => a.doctorId == 'd1'), true);
  });
}
