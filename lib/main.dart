import 'package:flutter/material.dart';
import 'package:hungry_app/features/auth/view/login_screen.dart';
import 'package:hungry_app/features/auth/view/signup_screen.dart';
import 'package:hungry_app/features/splash.dart';
import 'package:hungry_app/root.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Root());
  }
}