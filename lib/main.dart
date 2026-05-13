import 'package:flutter/material.dart';
import 'data/feeds_list.dart';
import 'services/user_service.dart';
import 'services/storage_service.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const TechNewsAggApp());
}

class TechNewsAggApp extends StatelessWidget {
  const TechNewsAggApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechNewsAgg',
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF0D2B6E), brightness: Brightness.dark),
    useMaterial3: true,
  ),

      home: WelcomeScreen(),
    );
  }
}
