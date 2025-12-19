import 'package:flutter/material.dart';
import 'package:modul_15/mvc/view/mvcView.dart';
import 'package:modul_15/mvvm/view/mvvmView.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MvvmView());
  }
}
