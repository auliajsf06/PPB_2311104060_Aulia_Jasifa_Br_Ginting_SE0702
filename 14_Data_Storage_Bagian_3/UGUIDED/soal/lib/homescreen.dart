import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'mahasiswa_controller.dart';

class Homescreen extends StatelessWidget {
  Homescreen({super.key});

  final MahasiswaController controller =
      Get.put(MahasiswaController());

  final TextEditingController namaC = TextEditingController();
  final TextEditingController nimC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CRUD GetX API')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: namaC,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              controller: nimC,
              decoration: const InputDecoration(labelText: 'NIM'),
            ),
            const SizedBox(height: 12),

            Obx(() => ElevatedButton(
                  onPressed: () {
                    if (controller.idEdit.value.isEmpty) {
                      controller.addData(namaC.text, nimC.text);
                    } else {
                      controller.updateData(
                        controller.idEdit.value,
                        namaC.text,
                        nimC.text,
                      );
                    }
                    namaC.clear();
                    nimC.clear();
                  },
                  child: Text(
                    controller.idEdit.value.isEmpty
                        ? 'Tambah Data'
                        : 'Update Data',
                  ),
                )),

            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: controller.getData,
              child: const Text('GET DATA'),
            ),

            const Divider(),

            Obx(() => controller.isLoading.value
                ? const CircularProgressIndicator()
                : Expanded(
                    child: ListView.builder(
                      itemCount: controller.mahasiswaList.length,
                      itemBuilder: (context, index) {
                        final item =
                            controller.mahasiswaList[index];
                        return Card(
                          child: ListTile(
                            title: Text(item['name']),
                            subtitle: Text(item['nim']),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () {
                                    controller.idEdit.value =
                                        item['id'];
                                    namaC.text = item['name'];
                                    nimC.text = item['nim'];
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () =>
                                      controller.deleteData(item['id']),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  )),
          ],
        ),
      ),
    );
  }
}
