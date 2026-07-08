import 'package:flutter/material.dart';
import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:holticare_app/auth/main_page.dart'; // <-- BARIS INI YANG MEMPERBAIKI ERROR

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterSplashScreen.fadeIn(
      backgroundColor: Colors.white,
      childWidget: SizedBox(
        height: 200,
        // Pastikan Anda sudah menambahkan logo ke folder assets/images/
        child: Image.asset('assets/images/holticare_logo.png'),
      ),
      onAnimationEnd: () => debugPrint("Splash Screen Selesai"),
      // Halaman selanjutnya setelah splash screen selesai
      nextScreen: const MainPage(),
    );
  }
}