import 'package:flutter/material.dart';

import 'calculator_screen.dart';
import 'theme.dart';

void main() {
  runApp(const PythagoreanApp());
}

class PythagoreanApp extends StatelessWidget {
  const PythagoreanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Triangle Calculator',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const CalculatorScreen(),
    );
  }
}
