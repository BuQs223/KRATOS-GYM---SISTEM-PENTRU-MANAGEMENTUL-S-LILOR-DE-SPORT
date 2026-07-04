import 'package:flutter/material.dart';

import 'check_in_history_screen.dart';

void main() {
  runApp(const KratosCheckInsDemoApp());
}

class KratosCheckInsDemoApp extends StatelessWidget {
  const KratosCheckInsDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KRATOS Gym Check-ins',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE53E3E),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const CheckInHistoryScreen(),
    );
  }
}
