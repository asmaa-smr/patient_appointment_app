import 'package:flutter/material.dart';
import '../app_router.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});
  @override Widget build(BuildContext context) {
    final name = TextEditingController();
    final phone = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        TextField(controller: name, decoration: const InputDecoration(labelText: 'Full name')),
        const SizedBox(height: 12),
        TextField(controller: phone, decoration: const InputDecoration(labelText: 'Phone')),
        const SizedBox(height: 20),
        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Navigator.pushReplacementNamed(context, AppRouter.otp), child: const Text('Next'))),
      ])),
    );
  }
}
