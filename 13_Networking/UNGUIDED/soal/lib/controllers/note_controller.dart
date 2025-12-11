import 'package:get/get.dart';

class NoteController extends GetxController {
  // List catatan (judul + deskripsi)
  RxList<Map<String, String>> notes = <Map<String, String>>[].obs;

  // Tambah catatan
  void addNote(String title, String desc) {
    notes.add({"title": title, "desc": desc});
  }

  // Hapus catatan berdasarkan index
  void deleteNote(int index) {
    notes.removeAt(index);
  }
}
