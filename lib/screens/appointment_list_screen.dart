// lib/screens/appointment_list_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import 'appointment_details_screen.dart';

class AppointmentListScreen extends StatelessWidget {
  const AppointmentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appointments = context.watch<AppState>().appointments;

    return Scaffold(
      appBar: AppBar(
        title: const Text("📅 مواعيدي"),
        centerTitle: true,
      ),
      body: appointments.isEmpty
          ? const Center(
        child: Text(
          "لا يوجد مواعيد بعد",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: appointments.length,
        itemBuilder: (context, index) {
          final appointment = appointments[index];

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.calendar_today, color: Colors.blue),
              title: Text(
                appointment.patientName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                "الطبيب: ${context.read<AppState>().getDoctorName(appointment.doctorId)}\n"
                    "📅 ${appointment.start}",
              ),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AppointmentDetailsScreen(
                      appointmentId: appointment.id,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

