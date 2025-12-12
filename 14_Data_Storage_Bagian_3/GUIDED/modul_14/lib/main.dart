import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:modul_14/homescreen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Homescreen());
  }
}
