import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../state/app_state.dart';
import '../models/appointment.dart';
import 'appointment_list_screen.dart';
import 'home_screen.dart';

class AppointmentDetailsScreen extends StatelessWidget {
  final String appointmentId;
  const AppointmentDetailsScreen({super.key, required this.appointmentId});

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);

    final appt = app.appointments.firstWhere(
          (a) => a.id == appointmentId,
      orElse: () => Appointment(
        id: '',
        patientName: '',
        doctorId: '',
        start: DateTime.now(),
        durationMinutes: 30,
        status: AppointmentStatus.pending,
        createdAt: DateTime.now(),
      ),
    );

    if (appt.id.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('تفاصيل الموعد')),
        body: const Center(child: Text('⚠️ الموعد غير موجود')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('تفاصيل الموعد')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('👤 المريض: ${appt.patientName}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('🩺 الطبيب: ${app.getDoctorName(appt.doctorId)}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('📅 التاريخ: ${DateFormat('dd MMM yyyy • HH:mm').format(appt.start)}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('⏱ مدة الموعد: ${appt.durationMinutes} دقيقة', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('📌 الحالة: ${appt.status.name}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 24),

            Row(
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.edit_calendar),
                  label: const Text('إعادة الجدولة'),
                  onPressed: () async {
                    final newDate = await showDatePicker(
                      context: context,
                      initialDate: appt.start,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (newDate == null) return;

                    final newTime = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.fromDateTime(appt.start),
                    );
                    if (newTime == null) return;

                    final dt = DateTime(newDate.year, newDate.month, newDate.day, newTime.hour, newTime.minute);

                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('تأكيد إعادة الجدولة'),
                        content: Text('هل تريد حفظ الموعد الجديد يوم ${DateFormat('dd MMM yyyy • HH:mm').format(dt)}؟'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
                          ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('تأكيد')),
                        ],
                      ),
                    );

                    if (confirm == true) {
                      try {
                        await app.updateAppointment(appt.id, dt);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('✅ تم إعادة جدولة الموعد إلى ${DateFormat('dd MMM yyyy • HH:mm').format(dt)}')),
                          );
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const AppointmentListScreen()),
                          );
                        }
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('❌ خطأ أثناء إعادة الجدولة: $e')),
                          );
                        }
                      }
                    }
                  },
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  icon: const Icon(Icons.cancel_outlined),
                  label: const Text('إلغاء'),
                  onPressed: () async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('تأكيد الإلغاء'),
                        content: const Text('هل تريد إلغاء الموعد بشكل نهائي؟'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('لا')),
                          ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('نعم، إلغاء')),
                        ],
                      ),
                    );

                    if (ok == true) {
                      try {
                        await app.removeAppointment(appt.id);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('🗑️ تم إلغاء الموعد بنجاح')),
                          );
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const AppointmentListScreen()),
                          );
                        }
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('❌ خطأ أثناء الإلغاء: $e')),
                          );
                        }
                      }
                    }
                  },
                ),
              ],
            ),

            const Spacer(),

            Center(
              child: TextButton.icon(
                icon: const Icon(Icons.home),
                label: const Text('العودة إلى الرئيسية', style: TextStyle(fontSize: 16)),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                        (route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


