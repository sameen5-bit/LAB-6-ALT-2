import 'package:flutter/material.dart';
import 'bmi_screen.dart';

void main() {
  runApp(const ImperialBmiApp());
}

class ImperialBmiApp extends StatelessWidget {
  const ImperialBmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BmiScreen(),
    );
  }
}
