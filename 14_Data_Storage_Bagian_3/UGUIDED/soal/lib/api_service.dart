import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseURL =
      'https://693bba48b762a4f15c3e08c6.mockapi.io/mahasiswa';

  Future<List<dynamic>> fetchData() async {
    final response = await http.get(Uri.parse(baseURL));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Gagal mengambil data');
    }
  }

  Future<void> postData(String name, String nim) async {
    final response = await http.post(
      Uri.parse(baseURL),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'name': name, 'nim': nim}),
    );

    if (response.statusCode != 201) {
      throw Exception('Gagal menambahkan data');
    }
  }

  Future<void> updateData(String id, String name, String nim) async {
    final response = await http.put(
      Uri.parse('$baseURL/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'name': name, 'nim': nim}),
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal memperbarui data');
    }
  }

  Future<void> deleteData(String id) async {
    final response = await http.delete(Uri.parse('$baseURL/$id'));

    if (response.statusCode != 200) {
      throw Exception('Gagal menghapus data');
    }
  }
}
