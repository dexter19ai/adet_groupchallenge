import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const BarangayClearApp());
}

class BarangayClearApp extends StatelessWidget {
  const BarangayClearApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BarangayClear',
      theme: ThemeData(
        primaryColor: const Color(0xFF1565D8),
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565D8),
          primary: const Color(0xFF1565D8),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}