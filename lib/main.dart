import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portal de Formación',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Un tono verde institucional para darle identidad al aplicativo
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF39A900)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
