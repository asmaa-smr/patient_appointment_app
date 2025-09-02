import 'package:flutter_test/flutter_test.dart';
import 'package:patient_appointment_app/state/app_state.dart';
import 'package:patient_appointment_app/models/appointment.dart';
import 'package:patient_appointment_app/services/hive_service.dart';

void main() {
  late AppState appState;
  late HiveService hiveService;

  setUp(() async {
    hiveService = HiveService(); // ✅ استخدم النسخة العادية
    appState = AppState(hiveService: hiveService);
  });

  test('Add doctor works correctly', () async {
    await appState.addDoctor('Dr. Test', 'Cardiologist');

    expect(appState.doctors.length, 1);
    expect(appState.doctors.first.name, 'Dr. Test');
    expect(appState.doctors.first.specialty, 'Cardiologist');
  });

  test('Add appointment works correctly', () async {
    await appState.addDoctor('Dr. Test', 'Dermatologist');
    final doctor = appState.doctors.first;

    final id = await appState.addAppointment(
      doctor.id,
      'Patient One',
      DateTime(2025, 1, 1, 10, 0),
    );

    final appt = appState.appointments.firstWhere((a) => a.id == id);
    expect(appt.patientName, 'Patient One');
    expect(appt.doctorId, doctor.id);
    expect(appt.status, AppointmentStatus.pending);
  });

  test('Update appointment works correctly', () async {
    await appState.addDoctor('Dr. Test', 'Pediatrician');
    final doctor = appState.doctors.first;

    final id = await appState.addAppointment(
      doctor.id,
      'Patient One',
      DateTime(2025, 1, 1, 10, 0),
    );

    final newDate = DateTime(2025, 1, 1, 12, 0);
    await appState.updateAppointment(id, newDate);

    final appt = appState.appointments.firstWhere((a) => a.id == id);
    expect(appt.start, newDate);
  });
}
