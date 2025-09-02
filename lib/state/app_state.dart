import 'package:flutter/foundation.dart';
import '../services/hive_service.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';

class AppState extends ChangeNotifier {
  final HiveService hiveService;
  bool _initializedDoctors = false;

  AppState({required this.hiveService}) {
    _initDoctors();
  }


  List<Doctor> get doctors => hiveService.doctors;
  List<Appointment> get appointments => hiveService.appointments;


  Doctor? getDoctorById(String id) => hiveService.getDoctorById(id);
  String getDoctorName(String id) => hiveService.getDoctorName(id);


  Future<String> addAppointment(String doctorId, String patientName, DateTime start,
      {int durationMinutes = 30,
        AppointmentStatus status = AppointmentStatus.pending}) async {
    final id = await hiveService.addAppointment(doctorId, patientName, start,
        durationMinutes: durationMinutes, status: status);
    notifyListeners();
    return id;
  }

  Future<void> updateAppointment(String id, DateTime newStart) async {
    await hiveService.updateAppointment(id, newStart);
    notifyListeners();
  }

  Future<void> removeAppointment(String id) async {
    await hiveService.removeAppointment(id);
    notifyListeners();
  }

  Future<void> updateStatus(String id, AppointmentStatus status) async {
    await hiveService.updateStatus(id, status);
    notifyListeners();
  }


  Future<void> addDoctor(String name, String specialty, {String avatar = 'assets/images/default_doctor.png'}) async {
    await hiveService.addDoctor(name, specialty, avatar: avatar);
    notifyListeners();
  }


  Future<void> _initDoctors() async {
    if (_initializedDoctors) return;
    if (doctors.isEmpty) {
      await addDoctor('Dr. A', 'Cardiologist', avatar: 'assets/images/doc1.jpg');
      await addDoctor('Dr. B', 'Dermatologist', avatar: 'assets/images/doc2.jpg');
      await addDoctor('Dr. C', 'Pediatrician', avatar: 'assets/images/doc3.png');
    }
    _initializedDoctors = true;
  }
}



