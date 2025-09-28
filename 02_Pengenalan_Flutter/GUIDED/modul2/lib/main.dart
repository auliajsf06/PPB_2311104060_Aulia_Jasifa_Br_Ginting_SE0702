import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Homepage());
  }
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Aplikasi Pertama"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Container(
            height: 100,
            width: 100,
            color: Colors.deepOrangeAccent,
            child: Center(child: Container(height: 50, color: Colors.blue)),
          ),
          SizedBox(height: 20),
          Container(
            height: 100,
            width: 100,
            color: Colors.deepOrangeAccent,
            child: Center(child: Container(height: 50, color: Colors.blue)),
          ),
        ],
      ),
    );
  }
}
