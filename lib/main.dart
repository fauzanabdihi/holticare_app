import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:holticare_app/firebase_options.dart';
import 'package:holticare_app/screens/splash_screen.dart'; // <-- BARIS INI YANG MEMPERBAIKI ERROR

void main() async {
  // Pastikan semua widget sudah siap sebelum menjalankan Firebase
  WidgetsFlutterBinding.ensureInitialized();
  // Inisialisasi Firebase dengan opsi dari file firebase_options.dart
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Holticare',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      // Mulai dengan Splash Screen
      home: const SplashScreen(),
    );
  }
}