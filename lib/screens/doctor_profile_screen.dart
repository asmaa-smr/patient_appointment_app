import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import 'booking_screen.dart';

class DoctorProfileScreen extends StatelessWidget {
  final String doctorId;
  const DoctorProfileScreen({super.key, required this.doctorId});

  @override Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);
    final doc = app.getDoctorById(doctorId);
    if (doc == null) return Scaffold(appBar: AppBar(title: const Text('Doctor')), body: const Center(child: Text('Not found')));

    return Scaffold(
      appBar: AppBar(title: Text(doc.name)),
      body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        CircleAvatar(radius: 48, backgroundImage: AssetImage(doc.avatarUrl)),
        const SizedBox(height: 12),
        Text(doc.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(doc.specialty),
        const SizedBox(height: 16),
        Align(alignment: Alignment.centerLeft, child: Text('Work Days', style: Theme.of(context).textTheme.titleMedium)),
        const SizedBox(height: 8),
        for (final w in doc.workDays) Card(child: ListTile(title: Text(_weekdayName(w.weekday)), subtitle: Text(w.slots.join(' · ')))),
        const Spacer(),
        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=> BookingScreen(doctorId: doc.id))), child: const Text('Book Appointment'))),
      ])),
    );
  }

  String _weekdayName(int w) {
    switch (w) { case 1: return 'Monday'; case 2: return 'Tuesday'; case 3: return 'Wednesday'; case 4: return 'Thursday'; case 5: return 'Friday'; case 6: return 'Saturday'; default: return 'Sunday'; }
  }
}

