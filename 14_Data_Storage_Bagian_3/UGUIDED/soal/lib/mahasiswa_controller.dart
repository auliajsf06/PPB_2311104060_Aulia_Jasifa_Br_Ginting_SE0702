import 'package:get/get.dart';
import 'api_service.dart';

class MahasiswaController extends GetxController {
  final ApiService apiService = ApiService();

  var mahasiswaList = <dynamic>[].obs;
  var isLoading = false.obs;
  var idEdit = ''.obs;

  Future<void> getData() async {
    try {
      isLoading(true);
      mahasiswaList.value = await apiService.fetchData();
      Get.snackbar('Sukses', 'Data berhasil diambil');
    } finally {
      isLoading(false);
    }
  }

  Future<void> addData(String name, String nim) async {
    await apiService.postData(name, nim);
    await getData();
    Get.snackbar('Berhasil', 'Data berhasil ditambahkan');
  }

  Future<void> updateData(String id, String name, String nim) async {
    await apiService.updateData(id, name, nim);
    idEdit.value = '';
    await getData();
    Get.snackbar('Berhasil', 'Data berhasil diperbarui');
  }

  Future<void> deleteData(String id) async {
    await apiService.deleteData(id);
    await getData();
    Get.snackbar('Berhasil', 'Data berhasil dihapus');
  }
}
