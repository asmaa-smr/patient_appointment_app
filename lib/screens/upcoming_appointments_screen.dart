import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../services/hive_service.dart';
import '../models/appointment.dart';

class UpcomingAppointmentsScreen extends StatelessWidget {
  const UpcomingAppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hive = Provider.of<HiveService>(context);
    final now = DateTime.now();

    final upcoming = hive.appointments
        .where((a) =>
    a.start.isAfter(now) &&
        (a.status == AppointmentStatus.pending ||
            a.status == AppointmentStatus.approved))
        .toList()
      ..sort((a, b) => a.start.compareTo(b.start));

    return Scaffold(
      appBar: AppBar(title: const Text('📅 المواعيد القادمة')),
      body: upcoming.isEmpty
          ? const Center(child: Text('لا توجد مواعيد قادمة'))
          : ListView.builder(
        itemCount: upcoming.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (_, i) {
          final a = upcoming[i];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading:
              const Icon(Icons.calendar_today, color: Colors.blue),
              title: Text(hive.getDoctorName(a.doctorId)),
              subtitle: Text(
                "${a.patientName} • ${DateFormat('dd MMM yyyy • HH:mm').format(a.start)}",
              ),
              trailing: Text(
                a.status.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () => _showDetailsSheet(context, hive, a),
            ),
          );
        },
      ),
    );
  }

  void _showDetailsSheet(
      BuildContext context, HiveService hive, Appointment a) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(hive.getDoctorName(a.doctorId)),
                subtitle:
                Text(DateFormat('EEE, dd MMM • HH:mm').format(a.start)),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    icon: const Icon(Icons.edit_calendar),
                    label: const Text('إعادة الجدولة'),
                    onPressed: () async {
                      final newDate = await showDatePicker(
                        context: context,
                        initialDate: a.start,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(
                          const Duration(days: 365),
                        ),
                      );
                      if (newDate == null) return;

                      final newTime = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.fromDateTime(a.start),
                      );
                      if (newTime == null) return;

                      final dt = DateTime(newDate.year, newDate.month,
                          newDate.day, newTime.hour, newTime.minute);

                      try {
                        await hive.updateAppointment(a.id, dt);
                        if (context.mounted) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('✅ تم إعادة الجدولة')),
                          );
                        }
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('❌ خطأ: $e')),
                          );
                        }
                      }
                    },
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.cancel),
                    label: const Text('إلغاء'),
                    onPressed: () async {
                      await hive.removeAppointment(a.id);
                      if (context.mounted) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('🗑️ تم إلغاء الموعد')),
                        );
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}






