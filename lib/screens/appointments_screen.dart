// lib/screens/appointments_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../app_router.dart';
import 'package:intl/intl.dart';

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);
    final list = app.appointments;

    return Scaffold(
      appBar: AppBar(title: const Text('Appointments')),
      body: list.isEmpty
          ? const Center(child: Text('No appointments yet'))
          : ListView.builder(
        itemCount: list.length,
        itemBuilder: (_, i) {
          final a = list[i];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.calendar_today, color: Colors.blue),
              title: Text(app.getDoctorName(a.doctorId)),
              subtitle: Text(
                '${a.patientName} • ${DateFormat('dd MMM yyyy • HH:mm').format(a.start)}',
              ),
              trailing: Text(a.status.name),
              onTap: () => Navigator.pushNamed(
                context,
                AppRouter.appointmentDetails,
                arguments: a.id,
              ),
            ),
          );
        },
      ),
    );
  }
}


