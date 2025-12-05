import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/route_manager.dart';
import 'package:modul_13/counterPage.dart';
import 'package:modul_13/ruangUji.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      getPages: [
        GetPage(name: "/", page: () => Counterpage()),
        GetPage(name: "ruanguji", page: () => Ruanguji()),
      ],
    );
  }
}

class counterController extends GetxController {
  RxInt count = 0.obs;

  void increment() => count++;
}
