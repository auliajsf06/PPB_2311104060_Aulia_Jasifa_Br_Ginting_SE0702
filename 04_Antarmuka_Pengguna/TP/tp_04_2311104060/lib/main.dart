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
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Rekomendasi Wisata'),
          backgroundColor: const Color(0xFF70B7E0), // warna laut Raja Ampat
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text(
                    'Raja Ampat',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Image.network(
                    'https://images.pexels.com/photos/2583852/pexels-photo-2583852.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=650&w=940',
                    height: 250,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Text(
                        'Gagal memuat gambar',
                        style: TextStyle(color: Colors.red),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Raja Ampat merupakan gugusan kepulauan yang terletak di Papua Barat, Indonesia. '
                    'Tempat ini terkenal dengan keindahan bawah lautnya yang menakjubkan dan merupakan salah satu '
                    'spot menyelam terbaik di dunia. Perairannya yang jernih, terumbu karang yang beragam, dan '
                    'kehidupan laut yang melimpah menjadikan Raja Ampat destinasi impian bagi para pecinta alam '
                    'dan petualangan laut.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Menuju Raja Ampat 🏝️')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF008CBA), // biru laut
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Kunjungi Tempat',
                      style: TextStyle(
                        fontSize: 16,
                        color:
                            Colors.white, // warna font tombol diubah ke putih
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
