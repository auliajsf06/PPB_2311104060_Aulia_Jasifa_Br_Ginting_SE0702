import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/mahasiswa_model.dart';

class ApiService {
  final String baseUrl =
      'https://693bba48b762a4f15c3e08c6.mockapi.io/mahasiswa';

  Future<List<Mahasiswa>> fetchMahasiswa() async {
    final response = await http.get(Uri.parse(baseUrl));
    final data = json.decode(response.body) as List;
    return data.map((e) => Mahasiswa.fromJson(e)).toList();
  }

  Future<void> addMahasiswa(String name, String nim) async {
    await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'name': name, 'nim': nim}),
    );
  }

  Future<void> updateMahasiswa(String id, String name, String nim) async {
    await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'name': name, 'nim': nim}),
    );
  }

  Future<void> deleteMahasiswa(String id) async {
    await http.delete(Uri.parse('$baseUrl/$id'));
  }
}
