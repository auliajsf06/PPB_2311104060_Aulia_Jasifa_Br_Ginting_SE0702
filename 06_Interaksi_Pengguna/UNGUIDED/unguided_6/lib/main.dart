import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

// Controller global
TextEditingController inputNama = TextEditingController();
TextEditingController inputEmail = TextEditingController();
String nama = "";
String email = "";

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      halamanHome(),
      const Center(child: Text("Ini adalah halaman Search")),
      const Center(child: Text("Ini adalah halaman Profil")),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Unguided 6 Interaksi Pengguna",
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Beranda",
            style: GoogleFonts.poppins(
              color: Colors.white, // tulisan putih
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 80, 0, 0),
          centerTitle: true,
        ),
        body: pages[currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          selectedItemColor: const Color.fromARGB(255, 80, 0, 0),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      ),
    );
  }

  Widget halamanHome() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start, // posisinya di atas
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10), // sedikit jarak dari appbar

            TextField(
              controller: inputNama,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: "Masukkan Nama...",
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: inputEmail,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: "Masukkan Email...",
              ),
            ),
            const SizedBox(height: 12),

            Align(
              alignment: Alignment.center, // tombol di tengah
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 80, 0, 0),
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 30,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    nama = inputNama.text;
                    email = inputEmail.text;
                  });
                },
                child: const Text(
                  "Submit",
                  style: TextStyle(color: Colors.white), // teks putih
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
