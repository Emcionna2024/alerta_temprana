import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'pantallas/forgot_password_screen.dart';
import 'pantallas/login_screen.dart';
import 'pantallas/reset_password_screen.dart';
import 'servicios/password_recovery_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const EduQuestAusenciasApp());
}

class EduQuestAusenciasApp extends StatelessWidget {
  const EduQuestAusenciasApp({super.key});

  @override
  Widget build(BuildContext context) {
    final recoveryService = PasswordRecoveryService(
      baseUrl: 'http://localhost:3000/api',
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EduQuest - Alerta Temprana',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0F1D),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00D2A0),
          secondary: Color(0xFF38BDF8),
          surface: Color(0xFF0F1B2E),
          error: Color(0xFFEF4444),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A0F1D),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF132238),
          labelStyle: const TextStyle(color: Color(0xFF94A3B8)),
          prefixIconColor: const Color(0xFF38BDF8),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF1E293B)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF1E293B)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF00D2A0), width: 1.5),
          ),
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/olvide-contrasena': (context) => ForgotPasswordScreen(
              recoveryService: recoveryService,
            ),
        '/restablecer-contrasena': (context) => ResetPasswordScreen(
              recoveryService: recoveryService,
            ),
      },
    );
  }
}