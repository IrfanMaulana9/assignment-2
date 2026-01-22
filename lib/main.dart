import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Theater App',
      // Menonaktifkan debug banner yang tampak seperti garis hitam
      debugShowCheckedModeBanner: false, // <--- PERBAIKAN UTAMA
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',
        textTheme: GoogleFonts.poppinsTextTheme(),
        primaryColor: const Color(0xFF2C3E50),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const LoginScreen(),
    );
  }
}