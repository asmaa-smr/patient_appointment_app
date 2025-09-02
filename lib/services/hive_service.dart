import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';
import 'notifications_service.dart';

class HiveService {
  final _uuid = const Uuid();
  late Box _metaBox;
  late Box _doctorsBox;
  late Box _appointmentsBox;

  List<Doctor> _doctors = [];
  List<Appointment> _appointments = [];

  List<Doctor> get doctors => _doctors;
  List<Appointment> get appointments => _appointments;

  Future<void> init() async {
    await Hive.initFlutter();
    _metaBox = await Hive.openBox('meta');
    _doctorsBox = await Hive.openBox('doctors');
    _appointmentsBox = await Hive.openBox('appointments');

    await _seedIfNeeded();
    await _loadAll();
    await NotificationsService.instance.init();
  }

  Future<void> _seedIfNeeded() async {
    final seeded = _metaBox.get('seed_loaded', defaultValue: false) as bool;
    if (seeded) return;
    final str = await rootBundle.loadString('assets/seed/seed_doctors.json');
    final map = json.decode(str) as Map<String, dynamic>;
    final list = (map['doctors'] as List<dynamic>);
    for (final d in list) {
      await _doctorsBox.put(d['id'], d);
    }
    await _metaBox.put('seed_loaded', true);
  }

  Future<void> _loadAll() async {
    _doctors = _doctorsBox.values
        .map((e) => Doctor.fromMap(Map<String, dynamic>.from(e)))
        .toList();
    _appointments = _appointmentsBox.values
        .map((e) => Appointment.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> addDoctor(String name, String specialty,
      {String avatar = 'assets/images/default_doctor.png'}) async {
    final id = _uuid.v4();
    final doc = Doctor(
        id: id, name: name, specialty: specialty, avatarUrl: avatar, workDays: []);
    await _doctorsBox.put(doc.id, doc.toMap());
    _doctors.add(doc);
  }

  Doctor? getDoctorById(String id) {
    try {
      return _doctors.firstWhere((d) => d.id == id);
    } catch (e) {
      return null;
    }
  }

  String getDoctorName(String id) {
    final d = getDoctorById(id);
    return d?.name ?? 'غير معروف';
  }

  bool _conflicts(String doctorId, DateTime start) {
    return _appointments.any((a) =>
    a.doctorId == doctorId &&
        a.start.isAtSameMomentAs(start) &&
        (a.status == AppointmentStatus.pending ||
            a.status == AppointmentStatus.approved));
  }

  Future<String> addAppointment(
      String doctorId,
      String patientName,
      DateTime start, {
        int durationMinutes = 30,
        AppointmentStatus status = AppointmentStatus.pending,
      }) async {
    if (start.isBefore(DateTime.now())) throw Exception('لا يمكن الحجز في الماضي');
    if (_conflicts(doctorId, start)) throw Exception('الوقت محجوز بالفعل');

    final id = _uuid.v4();
    final appt = Appointment(
      id: id,
      doctorId: doctorId,
      patientName: patientName,
      start: start,
      durationMinutes: durationMinutes,
      status: status,
      createdAt: DateTime.now(),
    );

    await _appointmentsBox.put(appt.id, appt.toMap());
    _appointments.add(appt);


    final reminder = start.subtract(const Duration(hours: 1));
    if (reminder.isAfter(DateTime.now())) {
      await NotificationsService.instance.scheduleNotification(
          appt.id, reminder,
          title: 'تذكير الموعد', body: '${getDoctorName(doctorId)} - ${appt.patientName}');
    }

    return id;
  }

  Future<void> updateAppointment(String id, DateTime newStart) async {
    final idx = _appointments.indexWhere((a) => a.id == id);
    if (idx == -1) throw Exception('Appointment not found');
    final appt = _appointments[idx];
    if (newStart.isBefore(DateTime.now())) throw Exception('لا يمكن إعادة الجدولة إلى الماضي');
    if (_conflicts(appt.doctorId, newStart)) throw Exception('الوقت غير متاح');

    final updated = appt.copyWith(start: newStart);
    _appointments[idx] = updated;
    await _appointmentsBox.put(id, updated.toMap());
    await NotificationsService.instance.cancelNotification(id);

    final reminder = newStart.subtract(const Duration(hours: 1));
    if (reminder.isAfter(DateTime.now())) {
      await NotificationsService.instance.scheduleNotification(
          id, reminder,
          title: 'تذكير الموعد (معدل)',
          body: '${getDoctorName(updated.doctorId)} - ${updated.patientName}');
    }
  }

  Future<void> removeAppointment(String id) async {
    await _appointmentsBox.delete(id);
    _appointments.removeWhere((a) => a.id == id);
    await NotificationsService.instance.cancelNotification(id);
  }

  Future<void> updateStatus(String id, AppointmentStatus status) async {
    final idx = _appointments.indexWhere((a) => a.id == id);
    if (idx == -1) return;
    final updated = _appointments[idx].copyWith(status: status);
    _appointments[idx] = updated;
    await _appointmentsBox.put(id, updated.toMap());
    if (status == AppointmentStatus.canceled ||
        status == AppointmentStatus.completed ||
        status == AppointmentStatus.declined) {
      await NotificationsService.instance.cancelNotification(id);
    }
  }
}




