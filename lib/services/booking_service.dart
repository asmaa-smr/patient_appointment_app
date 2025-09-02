import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/hive_service.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // animation controller for button badge effect
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
      lowerBound: 0.8,
      upperBound: 1.0,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    // show welcome message
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Your health matters!",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          duration: Duration(seconds: 3),
          backgroundColor: Colors.blueAccent,
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _selectDateTime(BuildContext context, Doctor doctor) async {
    final hiveService = Provider.of<HiveService>(context, listen: false);

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (pickedDate == null) return;

    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime == null) return;

    final dateTime = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    String patientName = "";
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Book with ${doctor.name}"),
          content: TextField(
            decoration: const InputDecoration(labelText: "Patient Name"),
            onChanged: (val) => patientName = val,
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel")),
            ElevatedButton(
                onPressed: () async {
                  if (patientName.isEmpty) patientName = "No Name";

                  await hiveService.addAppointment(
                    doctor.id,
                    patientName,
                    dateTime,
                  );
                  Navigator.pop(context);

                  // animated snack bar
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: const [
                          Icon(Icons.check_circle, color: Colors.white),
                          SizedBox(width: 10),
                          Text("Appointment booked successfully!"),
                        ],
                      ),
                      duration: const Duration(seconds: 2),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                child: const Text("Confirm"))
          ],
        );
      },
    );
  }

  Icon _getStatusIcon(AppointmentStatus status) {
    switch (status) {
      case AppointmentStatus.completed:
        return const Icon(Icons.check_circle, color: Colors.green, size: 28);
      case AppointmentStatus.missed:
        return const Icon(Icons.cancel, color: Colors.red, size: 28);
      case AppointmentStatus.pending:
      default:
        return const Icon(Icons.access_time, color: Colors.orange, size: 28);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hiveService = Provider.of<HiveService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Appointment"),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent, Colors.lightBlueAccent],
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlueAccent, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: hiveService.doctors.isEmpty
            ? const Center(
          child: Text(
            "No doctors available",
            style: TextStyle(fontSize: 18),
          ),
        )
            : ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: hiveService.doctors.length,
          itemBuilder: (context, index) {
            final doctor = hiveService.doctors[index];
            final appointmentsForDoctor = hiveService.appointments
                .where((a) => a.doctorId == doctor.id)
                .toList();
            final latestAppointment = appointmentsForDoctor.isNotEmpty
                ? appointmentsForDoctor.last
                : null;

            final appointmentStatus = latestAppointment != null
                ? latestAppointment.status
                : AppointmentStatus.pending;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: InkWell(
                onTap: () => _selectDateTime(context, doctor),
                borderRadius: BorderRadius.circular(20),
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        _getStatusIcon(appointmentStatus),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                doctor.name,
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 6),
                              Text("Specialty: ${doctor.specialty}"),
                              const SizedBox(height: 4),
                              Text(
                                "Status: ${appointmentStatus.name}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: appointmentStatus ==
                                      AppointmentStatus.completed
                                      ? Colors.green
                                      : appointmentStatus ==
                                      AppointmentStatus.missed
                                      ? Colors.red
                                      : Colors.orange,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ScaleTransition(
                          scale: _scaleAnimation,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(12)),
                            ),
                            onPressed: () async {
                              await _controller.forward();
                              await _controller.reverse();
                              _selectDateTime(context, doctor);
                            },
                            child: const Text("Book"),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}



