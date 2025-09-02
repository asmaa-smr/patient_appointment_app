import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';

class BookingScreen extends StatelessWidget {
  final String doctorId;
  const BookingScreen({super.key, required this.doctorId});

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);
    final doc = app.getDoctorById(doctorId);

    if (doc == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Book')),
        body: const Center(child: Text('Doctor not found')),
      );
    }

    Future<void> pickAndBook() async {
      final picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 365)),
      );
      if (picked == null) return;

      final wd = doc.workDays.firstWhere(
            (w) => w.weekday == picked.weekday,
        orElse: () => WorkDay(weekday: 0, slots: []),
      );

      if (wd.slots.isEmpty) {
        if (context.mounted) {
          showDialog(
            context: context,
            builder: (_) => const AlertDialog(content: Text('No slots available')),
          );
        }
        return;
      }

      final slot = await showModalBottomSheet<String>(
        context: context,
        builder: (_) => ListView(
          children: wd.slots
              .map((s) => ListTile(
            title: Text(s),
            onTap: () => Navigator.pop(context, s),
          ))
              .toList(),
        ),
      );
      if (slot == null) return;

      final parts = slot.split(':');
      final dt = DateTime(
        picked.year,
        picked.month,
        picked.day,
        int.parse(parts[0]),
        int.parse(parts[1]),
      );

      String name = '';
      final ok = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Book with ${doc.name}'),
          content: TextField(
            onChanged: (v) => name = v,
            decoration: const InputDecoration(hintText: 'Patient name'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Confirm'),
            ),
          ],
        ),
      );
      if (ok != true) return;

      try {
        await app.addAppointment(
          doc.id,
          name.isEmpty ? 'Patient' : name,
          dt,
          durationMinutes: 30, // يمكنك تغيير القيمة حسب الحاجة
          status: AppointmentStatus.pending,
        );

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('✅ تم حجز الموعد')),
          );
          Navigator.pop(context);
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('❌ خطأ أثناء الحجز: $e')),
          );
        }
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text('Book with ${doc.name}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              leading: CircleAvatar(backgroundImage: AssetImage(doc.avatarUrl)),
              title: Text(doc.name),
              subtitle: Text(doc.specialty),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: pickAndBook,
              child: const Text('Choose Date & Time'),
            ),
          ],
        ),
      ),
    );
  }
}


