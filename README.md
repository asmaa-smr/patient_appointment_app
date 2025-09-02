//Medical App (Local Storage Version) : 
--------------------------------------

This project is a Flutter mobile application designed to manage doctors and appointments locally using Hive as the local database.
The app is structured to include models, services, state management,
themes, widgets, screens, and tests.

(2) Project Structure :
--------------------
lib/
├── main.dart
├── models/
│   ├── doctor.dart
│   └── appointment.dart
├── services/
│   ├── hive_service.dart
│   └── mock_hive_service.dart
├── state/
│   └── app_state.dart
├── theme/
│   └── app_theme.dart
├── widgets/
│   └── (common reusable widgets used across screens)
└── screens/
├── home_screen.dart
├── appointment_screen.dart
├── doctor_screen.dart
└── account_screen.dart
------------ and more in screens
test/
├── appointment_test.dart 
---- booking_screen_test.dart
├── doctor_test.dart
└── hive_service_test.dart
-----ScreenShots-------
     ---------
\\ لاظهار السكرين شوت من الapp
### Login
![Login](assets/screenshots/login1.jpg)
![Login Alt](assets/screenshots/login2,3.jpg)

### Register
![Register](assets/screenshots/register.jpg)

### Sign In
![Sign In](assets/screenshots/sign.jpg)

### OTP
![OTP](assets/screenshots/otp.jpg)

### Home
![Home](assets/screenshots/home.jpg)

### Search
![Search](assets/screenshots/search.jpg)

### Patient
![Patient](assets/screenshots/patiant.jpg)

### Details
![Details](assets/screenshots/details.jpg)
![Details 2](assets/screenshots/details2.jpg)

### Date
![Date](assets/screenshots/date.jpg)

### Appointment
![Appointment](assets/screenshots/appointment.jpg)

-----------------Demo Vedio TO Show Application--------------
https://drive.google.com/file/d/1h-R9JPRc5VvqCu6osjsKvjo52ScKhOr3/view?usp=sharing

(3) Requirements : 
-------------------
- Flutter SDK >=2.17.0 <3.0.0
- Dart SDK compatible
- Packages:
    - provider
    - hive, hive_flutter
    - intl
    - flutter_local_notifications
    - path_provider
- Device: Android/iOS emulator or Web browser

---

(4) Models : 
----------------------

- Doctor: Represents a doctor with id, name, specialty, and avatar.

- Appointment: Represents an appointment with id, doctorId, patientName, start,
durationMinutes, status, and createdAt.

(5) Services : 
-----------------------

- HiveService: Handles actual storage of doctors and appointments using Hive boxes.

- MockHiveService: Provides fake/in-memory data for testing purposes without affecting real storage.

(6) State Management : 
----------------------

- AppState: A ChangeNotifier class that connects the UI with Hive services.
It manages the doctors and appointments, allowing operations like add, update, delete, and fetch.

(7) Theme : 
--------
AppTheme: Provides both light mode (soft blue with violet accent) and 
dark mode (dark violet with muted tones) for consistent UI across the app.

(8) Screens Explanation : 
-----------------------

- HomeScreen
Displays a summary of appointments and doctors. Acts as the main entry point after login.

- AppointmentScreen
Shows a list of appointments with options to add, edit, cancel, or reschedule.

- DoctorScreen
Displays a list of doctors with details (name, specialty, avatar). Allows adding new doctors.

- AccountScreen
Basic account settings screen, such as theme toggle (light/dark) and general preferences.
 ------------

-----------------------------

(9) Widgets : 
--------------

- Contains reusable UI components used across different screens, such as styled buttons, form fields, 
and appointment/doctor cards.

(9) Tests :
------------

- appointment_test.dart: Ensures adding and clearing appointments works as expected.

- doctor_test.dart: Checks doctor list correctness and data.

- hive_service_test.dart: Verifies basic service functionality like fetching and filtering appointments.

- booking_screen_test.dart : checks that the UI shows the key elements, accepts input,
- and successfully creates an appointment when the user confirms.


(10) How to Run : 
------------------

Install Flutter and set up an emulator or device.

Get dependencies

(11)  Run the app : flutter run
-----------------

(12) Run tests: flutter test
--------------


