import 'package:flutter/material.dart';

import 'screens/login_screen.dart';

void main() {
  runApp(const AgendaPlusApp());
}

class AgendaPlusApp extends StatelessWidget {
  const AgendaPlusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Agenda+',

      theme: ThemeData(
        brightness: Brightness.dark,

        scaffoldBackgroundColor: const Color(0xFF0F1020),

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C4DFF),

          brightness: Brightness.dark,
        ),

        useMaterial3: true,

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,

          elevation: 0,

          centerTitle: true,
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,

          fillColor: const Color(0xFF1B1D35),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),

            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),

            borderSide: BorderSide.none,
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7C4DFF),

            foregroundColor: Colors.white,

            minimumSize: const Size(double.infinity, 52),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),

      home: const LoginScreen(),
    );
  }
}
