import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:modul_13/main.dart';

class Counterpage extends StatefulWidget {
  const Counterpage({super.key});

  @override
  State<Counterpage> createState() => _CounterpageState();
}

class _CounterpageState extends State<Counterpage> {
  counterController counterController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(counterController.count.toString(())),
            ElevatedButton(
              onPressed: () {
                counterController.increment();
              },
              child: Text("Increment"),
            ),
            ElevatedButton(onPressed: () {}, child: Text("Ke Ruanguji")),
          ],
        ),
      ),
    );
  }
}
