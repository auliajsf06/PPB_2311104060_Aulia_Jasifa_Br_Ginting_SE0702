import 'package:flutter/material.dart';
import 'connection.dart';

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
      appBar: AppBar(title: Text("Perpustakaan Supabase")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // INSERT
            ElevatedButton(
              onPressed: () {
                insertData({
                  "judul": "Bumi",
                  "penulis": "Tere Liye",
                  "tahun_terbit": 2014,
                  "genre": "Fantasi",
                });
              },
              child: Text("Tambah Buku"),
            ),

            // READ
            ElevatedButton(
              onPressed: () {
                getData();
              },
              child: Text("Get Data Buku"),
            ),

            // UPDATE
            ElevatedButton(
              onPressed: () {
                updateData({
                  "id": "ISI_ID_BUKU",
                  "judul": "Bulan",
                  "penulis": "Tere Liye",
                  "tahun_terbit": 2015,
                  "genre": "Fantasi",
                });
              },
              child: Text("Update Buku"),
            ),

            // DELETE
            ElevatedButton(
              onPressed: () {
                deleteData("ISI_ID_BUKU");
              },
              child: Text("Delete Buku"),
            ),
          ],
        ),
      ),
    );
  }
}
