import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const SaverolaMobprogApp());
}

class SaverolaMobprogApp extends StatelessWidget {
  const SaverolaMobprogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'saverola_mobprog',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}