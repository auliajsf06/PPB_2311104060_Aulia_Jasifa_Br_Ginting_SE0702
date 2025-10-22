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
    {
      'nama': 'Labuan Bajo',
      'gambar': 'assets/Labuan Bajo.jpeg',
      'deskripsi':
          'Labuan Bajo dikenal sebagai gerbang menuju Taman Nasional Komodo dan pemandangan lautnya yang memukau.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // SliverAppBar
          SliverAppBar(
            expandedHeight: 220.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Rekomendasi Wisata Indonesia',
                style: TextStyle(
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      offset: Offset(1, 1),
                      blurRadius: 3,
                      color: Color.fromARGB(255, 123, 8, 8),
                    ),
                  ],
                ),
              ),
              background: Image.asset(
                'assets/Indonesia.jpeg',
                fit: BoxFit.cover,
              ),
            ),
            backgroundColor: const Color(0xFF70B7E0),
          ),

          // ✅ SliverList
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final wisata = wisataList[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 8,
                  shadowColor: Colors.blueAccent.withOpacity(0.4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                        child: Image.asset(
                          wisata['gambar']!,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              wisata['nama']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF005F73),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              wisata['deskripsi']!,
                              style: const TextStyle(fontSize: 16),
                              textAlign: TextAlign.justify,
                            ),
                            const SizedBox(height: 12),
                            Align(
                              alignment: Alignment.centerRight,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Menuju ${wisata['nama']} 🏞️',
                                      ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF008CBA),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                icon: const Icon(Icons.travel_explore),
                                label: const Text(
                                  'Kunjungi',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }, childCount: wisataList.length),
            ),
          ),
        ],
      ),
    );
  }
}
