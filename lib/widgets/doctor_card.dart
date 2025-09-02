// lib/widgets/doctor_card.dart
import 'package:flutter/material.dart';
import '../models/doctor.dart';
import '../app_router.dart';

class DoctorCard extends StatelessWidget {
  final Doctor doctor;
  const DoctorCard({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        leading: CircleAvatar(
          radius: 28,
          backgroundImage: AssetImage(doctor.avatarUrl),
        ),
        title: Text(
          doctor.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          doctor.specialty,
          style: const TextStyle(color: Colors.grey),
        ),
        trailing: ElevatedButton.icon(
          icon: const Icon(Icons.event_available, size: 18),
          label: const Text("Book"),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: () {
            if (doctor.id.isNotEmpty) {
              Navigator.pushNamed(
                context,
                AppRouter.doctorProfile,
                arguments: doctor.id,
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Doctor ID not available')),
              );
            }
          },
        ),
      ),
    );
  }
}


