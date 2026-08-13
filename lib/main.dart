import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const CommandeApp());
}

class CommandeApp extends StatelessWidget {
  const CommandeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Commande',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF009B7A),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}