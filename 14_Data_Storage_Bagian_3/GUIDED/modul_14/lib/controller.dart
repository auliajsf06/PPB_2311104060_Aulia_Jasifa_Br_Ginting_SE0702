import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseURL =
      'https://693bba48b762a4f15c3e08c6.mockapi.io/mahasiswa';
  List<dynamic> posts = [];

  Future<void> fetchData() async {
    try {
      final response = await http.get(Uri.parse(baseURL));
      if (response.statusCode == 200) {
        print("Data berhasil diambil");
        posts = json.decode(response.body);
        print("Response Body: ${response.body}");
        if (posts.isNotEmpty) {
          print("First item: ${posts[0]}");
        }
      }
    } catch (e) {
      throw Exception('Failed to fetch data: $e');
    }
  }

  Future<void> postData(String name, String nim) async {
    try {
      final response = await http.post(
        Uri.parse(baseURL),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'name': name, 'nim': nim}),
      );
      if (response.statusCode == 201) {
        print("Data dengan nama $name dan nim $nim berhasil dikirim");
      }
    } catch (e) {
      throw Exception('Failed to post data: $e');
    }
  }

  Future<void> updateData(String id, String name, String nim) async {
    try {
      final response = await http.put(
        Uri.parse("$baseURL/$id"),
        headers: {'Content-Type': 'aplication.json'},
        body: json.encode({"name": name, "nim": nim}),
      );

      if (response.statusCode == 200) {
        print("Data dengan nama $name dan nim $nim berhasil diubah");
      }
    } catch (e) {
      throw Exception("Failed to put data : $e");
    }
  }

  Future<void> deleteData(String id) async {
    try {
      final response = await http.delete(Uri.parse("$baseURL/$id"));

      if (response.statusCode == 200) {
        print("Data dengan id $id berhasil dihapus");
      }
    } catch (e) {
      throw Exception("Failed to delete data : $e");
    }
  }
}
