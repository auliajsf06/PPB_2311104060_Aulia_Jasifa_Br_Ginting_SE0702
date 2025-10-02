import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Soal Nomor 2"),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: const [
            // PerkalianWidget(),
            SizedBox(height: 20),
            HitungJumlahWidget(),
          ],
        ),
      ),
    );
  }
}

// ==============================
// SOAL NOMOR 1 - PERKALIAN
// ==============================
// class PerkalianWidget extends StatelessWidget {
//   const PerkalianWidget({super.key});

//   // Fungsi perkalian
//   int perkalian(int a, int b) {
//     return a * b;
//   }

//   @override
//   Widget build(BuildContext context) {
//     int hasil = perkalian(5, 6); // contoh pemanggilan fungsi

//     return Card(
//       elevation: 4,
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Soal Nomor 1 - Perkalian",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 10),
//             Text(
//               "Hasil perkalian 5 x 6 = $hasil",
//               style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// ==============================
// SOAL NOMOR 2 - PERULANGAN FOR & WHILE
// ==============================
class HitungJumlahWidget extends StatelessWidget {
  const HitungJumlahWidget({super.key});

  // Hitung jumlah dengan perulangan for
  int jumlahDenganFor() {
    int total = 0;
    for (int i = 1; i <= 10; i++) {
      total += i;
    }
    return total;
  }

  // Hitung jumlah dengan perulangan while
  int jumlahDenganWhile() {
    int total = 0;
    int i = 1;
    while (i <= 10) {
      total += i;
      i++;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    int hasilFor = jumlahDenganFor();
    int hasilWhile = jumlahDenganWhile();

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Soal Nomor 2 - Perulangan",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "Jumlah 1-10 dengan for = $hasilFor",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "Jumlah 1-10 dengan while = $hasilWhile",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
