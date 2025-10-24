import 'package:flutter/material.dart';
import 'features/home/home_page.dart';

void main() {
  runApp(const PlatoPormaApp());
}

class PlatoPormaApp extends StatelessWidget {
  const PlatoPormaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PlatoPorma',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orangeAccent),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
