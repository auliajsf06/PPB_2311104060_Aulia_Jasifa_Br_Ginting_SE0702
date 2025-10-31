import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:modul_07/model/model.dart';
import 'package:modul_07/pages/secondPage.dart';

void main() {
  runApp(MyApp());
}

// Future<void> loadJsonData() async {
//   final String response = await rootBundle.loadString("lib/model/model.json");
//   final data = json.decode(response);
//   Album album = Album.fromJson(data);
//   print(album.title);
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // loadJsonData();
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Halaman 1"),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Secondpage(title: "Halaman 2"),
                  ),
                );
              },
              child: Text("Next Page"),
            ),
          ],
        ),
      ),
    );
  }
}
