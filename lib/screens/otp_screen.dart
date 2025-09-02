import 'package:flutter/material.dart';
import '../app_router.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});
  @override Widget build(BuildContext context) {
    final otp = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('OTP')),
      body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        const Text('Enter 6 digit code'),
        TextField(controller: otp, keyboardType: TextInputType.number, maxLength: 6),
        const SizedBox(height: 12),
        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Navigator.pushReplacementNamed(context, AppRouter.tabs), child: const Text('Confirm'))),
      ])),
    );
  }
}

