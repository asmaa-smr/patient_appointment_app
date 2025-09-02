import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/hive_service.dart';
import 'add_doctor_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});
  @override Widget build(BuildContext context) {
    final hive = Provider.of<HiveService>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('الحساب')),
      body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        ListTile(leading: const CircleAvatar(child: Icon(Icons.person)), title: const Text('المستخدم'), subtitle: const Text('رقم: غير محدد')),
        const SizedBox(height: 12),
        ElevatedButton(onPressed: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=> const AddDoctorScreen())), child: const Text('أضف طبيب')),
        const SizedBox(height: 12),
        Expanded(child: ListView(children: hive.doctors.map((d)=> ListTile(title: Text(d.name), subtitle: Text(d.specialty))).toList())),
      ])),
    );
  }
}
