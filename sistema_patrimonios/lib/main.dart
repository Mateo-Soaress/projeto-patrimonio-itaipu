import 'package:flutter/material.dart';
import 'package:sistema_patrimonios/views/home_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.lightGreenAccent.shade700),
      ),
      home: HomePage(),
    );
  }
}
