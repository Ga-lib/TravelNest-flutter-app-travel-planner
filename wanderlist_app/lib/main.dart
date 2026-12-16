import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const TravelNestApp());
}

class TravelNestApp extends StatelessWidget {
  const TravelNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TravelNest',
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Roboto'),
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
