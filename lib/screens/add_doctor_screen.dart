import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';

class AddDoctorScreen extends StatelessWidget {
  const AddDoctorScreen({super.key});
  @override Widget build(BuildContext context) {
    final name = TextEditingController();
    final spec = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Add Doctor')),
      body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        TextField(controller: name, decoration: const InputDecoration(labelText: 'Name')),
        const SizedBox(height: 8),
        TextField(controller: spec, decoration: const InputDecoration(labelText: 'Specialty')),
        const SizedBox(height: 16),
        ElevatedButton(onPressed: () {
          if (name.text.isEmpty || spec.text.isEmpty) return;
          Provider.of<AppState>(context, listen: false).addDoctor(name.text, spec.text);
          Navigator.pop(context);
        }, child: const Text('Save')),
      ])),
    );
  }
}


