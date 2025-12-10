import 'package:flutter/material.dart';
import 'pages/onboarding.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Sederhana',
      debugShowCheckedModeBanner: false,
      home: Onboarding(),
    );
  }
}
