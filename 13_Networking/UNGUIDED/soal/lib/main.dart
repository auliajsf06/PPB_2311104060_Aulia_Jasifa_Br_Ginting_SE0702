import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/note_controller.dart';
import 'pages/home_page.dart';
import 'pages/add_note_page.dart';

void main() {
  // Inject controller sebelum aplikasi berjalan
  Get.put(NoteController());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      getPages: [
        GetPage(name: "/", page: () => HomePage()),
        GetPage(name: "/add", page: () => AddNotePage()),
      ],
    );
  }
}
