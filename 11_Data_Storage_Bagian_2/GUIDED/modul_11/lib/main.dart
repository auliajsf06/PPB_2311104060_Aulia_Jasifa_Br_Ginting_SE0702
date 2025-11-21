import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:modul_11/connectionn.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Connection();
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
      body: Center(
        child: Column(
          children: [
            // Insetr
            ElevatedButton(
              onPressed: () {
                insertData({"nama": "Aulia", "gaji": 20000});
              },
              child: Text("Tambah Data"),
            ),

            //Get
            ElevatedButton(
              onPressed: () {
                getData();
              },
              child: Text("Get Data"),
            ),

            // Update
            ElevatedButton(
              onPressed: () {
                updateData({"nama": "Jennie", "gaji": 40000, "id": 1});
              },
              child: Text("Upadate Data"),
            ),

            // Delete
            ElevatedButton(
              onPressed: () {
                deleteData("1");
              },
              child: Text("Delete Data"),
            ),
          ],
        ),
      ),
    );
  }
}
