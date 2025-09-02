// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../widgets/doctor_card.dart';
import '../app_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);
    final docs = app.doctors;

    return Scaffold(
      appBar: AppBar(title: const Text('Find Doctors')),
      body: docs.isEmpty
          ? const Center(child: Text('No doctors available'))
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: docs.length,
        itemBuilder: (_, i) => DoctorCard(doctor: docs[i]),
      ),
      floatingActionButton: docs.isNotEmpty
          ? FloatingActionButton(
        onPressed: () => Navigator.pushNamed(
          context,
          AppRouter.doctorProfile,
          arguments: docs.first.id,
        ),
        child: const Icon(Icons.add),
      )
          : null,
    );
  }
}

