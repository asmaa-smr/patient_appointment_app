import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'search.dart';
import 'appointments_screen.dart';
import 'account_screen.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});
  @override State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int idx = 0;
  final pages = const [HomeScreen(), SearchScreen(), AppointmentsScreen(), AccountScreen()];
  @override Widget build(BuildContext context) {
    return Scaffold(
      body: pages[idx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: idx,
        onTap: (i) => setState(()=> idx = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1565C0),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Appointments'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
        ],
      ),
    );
  }
}
