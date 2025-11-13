import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CureCart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Using a green color scheme to match the CureCart logo
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E8C4E),
          primary: const Color(0xFF1E8C4E),
        ),
        scaffoldBackgroundColor: Colors.grey.shade50,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF1E8C4E),
          elevation: 0,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
