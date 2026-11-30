import 'package:flutter/material.dart';

import 'calendario_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              const Icon(
                Icons.calendar_month_rounded,

                size: 90,

                color: Color(0xFF7C4DFF),
              ),

              const SizedBox(height: 20),

              const Text(
                "Agenda+",

                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Text(
                "Organize seus dias de forma simples",

                style: TextStyle(color: Colors.white.withValues(alpha: 0.6)),
              ),

              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,

                    MaterialPageRoute(
                      builder: (context) => const CalendarioScreen(),
                    ),
                  );
                },

                child: const Text("Entrar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
