class Mahasiswa {
  final String id;
  final String name;
  final String nim;

  Mahasiswa({required this.id, required this.name, required this.nim});

  factory Mahasiswa.fromJson(Map<String, dynamic> json) {
    return Mahasiswa(id: json['id'], name: json['name'], nim: json['nim']);
  }
}
