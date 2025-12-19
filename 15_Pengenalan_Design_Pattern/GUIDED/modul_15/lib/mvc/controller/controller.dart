import 'package:get/state_manager.dart';
import 'package:modul_15/mvc/model/model.dart';

class MahasiswaController extends GetxController {
  RxList listMahasiswa = <Mahasiswa>[].obs;

  // Add
  void tambahData(String nama, String nim, double ipk) {
    Mahasiswa newmahasiswa = Mahasiswa(nama: nama, nim: nim, ipk: ipk);
    listMahasiswa.add(newmahasiswa);
  }

  // Delete
  void hapusData(int index) {
    listMahasiswa.removeAt(index);
  }

  // Average
  double hitungData() {
    if (listMahasiswa.isEmpty) return 0;
    double avg = 0;
    for (var mhs in listMahasiswa) {
      avg += mhs.ipk;
    }
    return avg / listMahasiswa.length;
  }

  hitungRataRata() {}
}
