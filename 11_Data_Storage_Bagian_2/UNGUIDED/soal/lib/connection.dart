import 'package:supabase_flutter/supabase_flutter.dart';

void Connection() async {
  await Supabase.initialize(
    url: "https://sdrtmobpydivmcqrlwmv.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InNkcnRtb2JweWRpdm1jcXJsd212Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI4NTA5NTAsImV4cCI6MjA3ODQyNjk1MH0.JexD40XWYSY6d66eDcEyjO_5nNpclf-uXf9sKK6JPHU",
  );
}

final db = Supabase.instance.client;
String table = "perpustakaan"; // sesuai tugas!!

// CREATE
Future<void> insertData(Map<String, dynamic> row) async {
  try {
    await db.from(table).insert(row);
    print("Data buku berhasil ditambahkan");
  } catch (e) {
    print(e);
  }
}

// READ
Future<List> getData() async {
  try {
    final response = await db.from(table).select();
    print(response.toList().toString());
    return response;
  } catch (e) {
    print(e);
    return [];
  }
}

// UPDATE
Future<void> updateData(Map<String, dynamic> row) async {
  try {
    await db.from(table).update(row).eq("id", row["id"]);
    print("Data berhasil diupdate");
  } catch (e) {
    print(e);
  }
}

// DELETE
Future<void> deleteData(String id) async {
  try {
    await db.from(table).delete().eq("id", id);
    print("Data berhasil dihapus");
  } catch (e) {
    print(e);
  }
}
