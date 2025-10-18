import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

List<dynamic> nama = ["Aulia", "Jasifa", "Br", "Ginting"];
List<Color> warna = [
  Colors.pinkAccent,
  Colors.yellow,
  Colors.blueAccent,
  Colors.deepPurpleAccent,
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            // Sliver Grid
            SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) => Container(
                  height: 100,
                  width: 100,
                  color: warna[index],
                  child: Text("${nama[index]}"),
                ),
                childCount: nama.length,
              ),
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
              ),
            ),
            // SliverList
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => Container(
                  height: 100,
                  width: 100,
                  color: warna[index],
                  child: Text("${nama[index]}"),
                ),
                childCount: nama.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
