import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../viewmodel/mahasiswa_viewmodel.dart';

class Homescreen extends StatelessWidget {
  Homescreen({super.key});

  final MahasiswaViewModel vm = Get.put(MahasiswaViewModel());
  final namaC = TextEditingController();
  final nimC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CRUD MVVM GetX')),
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
            const SizedBox(height: 10),

            Obx(
              () => ElevatedButton(
                onPressed: () {
                  vm.selectedId.value.isEmpty
                      ? vm.addData(namaC.text, nimC.text)
                      : vm.updateData(
                          vm.selectedId.value,
                          namaC.text,
                          nimC.text,
                        );
                  namaC.clear();
                  nimC.clear();
                },
                child: Text(vm.selectedId.value.isEmpty ? 'Tambah' : 'Update'),
              ),
            ),

            const Divider(),

            Obx(
              () => vm.isLoading.value
                  ? const CircularProgressIndicator()
                  : Expanded(
                      child: ListView.builder(
                        itemCount: vm.mahasiswaList.length,
                        itemBuilder: (context, index) {
                          final mhs = vm.mahasiswaList[index];
                          return ListTile(
                            title: Text(mhs.name),
                            subtitle: Text(mhs.nim),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () {
                                    vm.selectedId.value = mhs.id;
                                    namaC.text = mhs.name;
                                    nimC.text = mhs.nim;
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () => vm.deleteData(mhs.id),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
