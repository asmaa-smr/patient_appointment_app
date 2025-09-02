import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:patient_appointment_app/state/app_state.dart';
import 'package:patient_appointment_app/app_router.dart';
import 'package:patient_appointment_app/theme.dart';
import 'package:patient_appointment_app/services/hive_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  final hiveService = HiveService();
  await hiveService.init();

  runApp(PatientApp(hiveService: hiveService));
}

class PatientApp extends StatelessWidget {
  final HiveService hiveService;
  const PatientApp({super.key, required this.hiveService});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState(hiveService: hiveService)),
        Provider<HiveService>.value(value: hiveService),
      ],
      child: Consumer<AppState>(
        builder: (context, app, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Patient Appointment App',
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            initialRoute: AppRouter.splash,
            onGenerateRoute: AppRouter.generateRoute,
          );
        },
      ),
    );
  }
}







