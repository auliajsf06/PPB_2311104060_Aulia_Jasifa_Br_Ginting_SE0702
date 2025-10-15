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
      home: const WisataPage(),
    );
  }
}

class WisataPage extends StatelessWidget {
  const WisataPage({super.key});

  // Data tempat wisata
  final List<Map<String, String>> wisataList = const [
    {
      'nama': 'Raja Ampat',
      'gambar': 'assets/Raja Ampat.jpeg',
      'deskripsi':
          'Raja Ampat terkenal dengan keindahan bawah lautnya dan menjadi salah satu spot menyelam terbaik di dunia.',
    },
    {
      'nama': 'Gunung Bromo',
      'gambar': 'assets/Gunung Bromo.jpeg',
      'deskripsi':
          'Gunung Bromo di Jawa Timur menawarkan pemandangan matahari terbit yang menakjubkan dan lautan pasir yang luas.',
    },
    {
      'nama': 'Tanah Lot',
      'gambar': 'assets/Tanah Lot.jpeg',
      'deskripsi':
          'Tanah Lot di Bali terkenal dengan pura yang berdiri di atas batu karang di tepi laut.',
    },
    {
      'nama': 'Danau Toba',
      'gambar': 'assets/Danau Toba.jpeg',
      'deskripsi':
          'Danau Toba adalah danau vulkanik terbesar di Indonesia dengan pulau Samosir di tengahnya.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rekomendasi Wisata Indonesia'),
        backgroundColor: const Color(0xFF70B7E0),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: wisataList.length,
        itemBuilder: (context, index) {
          final wisata = wisataList[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(15),
                  ),
                  child: Image.asset(
                    wisata['gambar']!,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        wisata['nama']!,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        wisata['deskripsi']!,
                        style: const TextStyle(fontSize: 16),
                        textAlign: TextAlign.justify,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Menuju ${wisata['nama']} 🏞️'),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF008CBA),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Kunjungi Tempat',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
