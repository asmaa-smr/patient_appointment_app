import '../models/doctor.dart';
import '../models/appointment.dart';

class MockHiveService {
  List<Doctor> doctors = [
    Doctor(
      id: 'd1',
      name: 'Dr. Alice',
      specialty: 'Cardiology',
      avatarUrl: 'assets/images/doc1.jpg',
      workDays: [
        WorkDay(weekday: 1, slots: ['09:00', '10:00']),
        WorkDay(weekday: 2, slots: ['14:00', '15:00']),
      ],
    ),
    Doctor(
      id: 'd2',
      name: 'Dr. Bob',
      specialty: 'Dermatology',
      avatarUrl: 'assets/images/doc2.jpg',
      workDays: [
        WorkDay(weekday: 3, slots: ['11:00', '12:00']),
        WorkDay(weekday: 4, slots: ['16:00', '17:00']),
      ],
    ),
  ];

  List<Appointment> appointments = [
    Appointment(
      id: 'a1',
      doctorId: 'd1',
      patientName: 'Alice',
      start: DateTime.now(),
      durationMinutes: 30,
      status: AppointmentStatus.pending,
      createdAt: DateTime.now(),
    ),
    Appointment(
      id: 'a2',
      doctorId: 'd2',
      patientName: 'Bob',
      start: DateTime.now().add(const Duration(hours: 1)),
      durationMinutes: 30,
      status: AppointmentStatus.approved,
      createdAt: DateTime.now(),
    ),
  ];

  List<Doctor> getAllDoctors() => doctors;

  List<Appointment> getAppointmentsByDoctor(String doctorId) =>
      appointments.where((a) => a.doctorId == doctorId).toList();

  void addAppointment(Appointment appointment) {
    appointments.add(appointment);
  }

  void clearAppointments() {
    appointments.clear();
  }
}
