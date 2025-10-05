import 'dart:io';

void main() {
  // Program menentukan nilai berdasarkan input user

  stdout.write("Masukkan nilai: ");
  int nilai = int.parse(stdin.readLineSync()!);

  String hasil = cekNilai(nilai);
  print("$nilai merupakan $hasil");
}

String cekNilai(int nilai) {
  if (nilai > 70) {
    return "Nilai A";
  } else if (nilai > 40 && nilai <= 70) {
    return "Nilai B";
  } else if (nilai > 0 && nilai <= 40) {
    return "Nilai C";
  } else {
    return "";
  }
}
