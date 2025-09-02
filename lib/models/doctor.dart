class WorkDay {
  final int weekday; // 1..7 (Mon..Sun)
  final List<String> slots;

  WorkDay({required this.weekday, required this.slots});

  factory WorkDay.fromMap(Map<String, dynamic> m) => WorkDay(
    weekday: m['weekday'] as int,
    slots: List<String>.from(m['slots'] as List),
  );

  Map<String, dynamic> toMap() => {
    'weekday': weekday,
    'slots': slots,
  };
}

class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String avatarUrl;
  final List<WorkDay> workDays;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.avatarUrl,
    required this.workDays,
  });

  factory Doctor.fromMap(Map<String, dynamic> m) => Doctor(
    id: m['id'] as String,
    name: m['name'] as String,
    specialty: m['specialty'] as String,
    avatarUrl: m['avatarUrl'] as String? ?? 'assets/images/default_doctor.png',
    workDays: (m['workDays'] as List? ?? [])
        .map((e) => WorkDay.fromMap(Map<String, dynamic>.from(e)))
        .toList(),
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'specialty': specialty,
    'avatarUrl': avatarUrl,
    'workDays': workDays.map((w) => w.toMap()).toList(),
  };
}

