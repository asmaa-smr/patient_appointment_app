// lib/app_router.dart
import 'package:flutter/material.dart';
import 'package:patient_appointment_app/screens/splash_screen.dart';
import 'package:patient_appointment_app/screens/onboarding_screen.dart';
import 'package:patient_appointment_app/screens/login_screen.dart';
import 'package:patient_appointment_app/screens/register_screen.dart';
import 'package:patient_appointment_app/screens/otp_screen.dart';
import 'package:patient_appointment_app/screens/tabs_screen.dart';
import 'package:patient_appointment_app/screens/doctor_profile_screen.dart';
import 'package:patient_appointment_app/screens/appointment_details_screen.dart';

class AppRouter {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const otp = '/otp';
  static const tabs = '/tabs';
  static const doctorProfile = '/doctor-profile';
  static const appointmentDetails = '/appointment-details';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case otp:
        return MaterialPageRoute(builder: (_) => const OtpScreen());
      case tabs:
        return MaterialPageRoute(builder: (_) => const TabsScreen());
      case doctorProfile:
        final id = settings.arguments as String?;
        if (id == null || id.isEmpty) {
          return MaterialPageRoute(
              builder: (_) => const Scaffold(
                body: Center(child: Text('Doctor ID not provided')),
              ));
        }
        return MaterialPageRoute(builder: (_) => DoctorProfileScreen(doctorId: id));
      case appointmentDetails:
        final id = settings.arguments as String?;
        if (id == null || id.isEmpty) {
          return MaterialPageRoute(
              builder: (_) => const Scaffold(
                body: Center(child: Text('Appointment ID not provided')),
              ));
        }
        return MaterialPageRoute(
            builder: (_) => AppointmentDetailsScreen(appointmentId: id));
      default:
        return MaterialPageRoute(
            builder: (_) => const Scaffold(
              body: Center(child: Text('Page not found')),
            ));
    }
  }
}
