import 'package:get/get.dart';
import '../model/mahasiswa_model.dart';
import '../service/api_service.dart';

class MahasiswaViewModel extends GetxController {
  final ApiService _apiService = ApiService();

  var mahasiswaList = <Mahasiswa>[].obs;
  var isLoading = false.obs;
  var selectedId = ''.obs;

  Future<void> loadData() async {
    isLoading(true);
    mahasiswaList.value = await _apiService.fetchMahasiswa();
    isLoading(false);
    Get.snackbar('Sukses', 'Data berhasil diambil');
  }

  Future<void> addData(String name, String nim) async {
    await _apiService.addMahasiswa(name, nim);
    loadData();
    Get.snackbar('Berhasil', 'Data berhasil ditambahkan');
  }

  Future<void> updateData(String id, String name, String nim) async {
    await _apiService.updateMahasiswa(id, name, nim);
    selectedId.value = '';
    loadData();
    Get.snackbar('Berhasil', 'Data berhasil diperbarui');
  }

  Future<void> deleteData(String id) async {
    await _apiService.deleteMahasiswa(id);
    loadData();
    Get.snackbar('Berhasil', 'Data berhasil dihapus');
  }
}
