enum AppointmentStatus { pending, approved, declined, completed, canceled, missed }

class Appointment {
  final String id;
  final String doctorId;
  final String patientName;
  final DateTime start;
  final int durationMinutes;
  final AppointmentStatus status;
  final DateTime createdAt;

  Appointment({
    required this.id,
    required this.doctorId,
    required this.patientName,
    required this.start,
    required this.durationMinutes,
    required this.status,
    required this.createdAt,
  });

  Appointment copyWith({DateTime? start, String? patientName, AppointmentStatus? status}) {
    return Appointment(
      id: id,
      doctorId: doctorId,
      patientName: patientName ?? this.patientName,
      start: start ?? this.start,
      durationMinutes: durationMinutes,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'doctorId': doctorId,
    'patientName': patientName,
    'start': start.toIso8601String(),
    'durationMinutes': durationMinutes,
    'status': status.name,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Appointment.fromMap(Map<String, dynamic> m) => Appointment(
    id: m['id'] as String,
    doctorId: m['doctorId'] as String,
    patientName: m['patientName'] as String,
    start: DateTime.parse(m['start'] as String),
    durationMinutes: (m['durationMinutes'] as num?)?.toInt() ?? 30,
    status: AppointmentStatus.values.firstWhere(
            (e) => e.name == (m['status'] as String),
        orElse: () => AppointmentStatus.pending),
    createdAt: DateTime.parse(m['createdAt'] as String),
  );
}

