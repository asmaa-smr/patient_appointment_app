import 'package:flutter/material.dart';
import '../app_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override Widget build(BuildContext context) {
    final phoneCtrl = TextEditingController();
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(children: [
        Image.asset('assets/images/app_logo.png', height: 220),
        const SizedBox(height: 12),
        const Text('Welcome Back', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1565C0))),
        const SizedBox(height: 8),
        TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone', prefixIcon: Icon(Icons.phone))),
        const SizedBox(height: 16),
        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Navigator.pushReplacementNamed(context, AppRouter.tabs), child: const Text('Login'))),
        TextButton(onPressed: () => Navigator.pushNamed(context, AppRouter.register), child: const Text('Create account')),
      ]))),
    );
  }
}







