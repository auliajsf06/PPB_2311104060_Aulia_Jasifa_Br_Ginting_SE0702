import 'dart:io';

void main() {
  // Program menampilkan piramida bintang
  stdout.write("Masukkan panjang piramida: ");
  int tinggi = int.parse(stdin.readLineSync()!);

  // Perulangan untuk membuat piramida
  for (int i = 1; i <= tinggi; i++) {
    // Cetak spasi
    for (int j = i; j < tinggi; j++) {
      stdout.write(" ");
    }

    // Cetak bintang
    for (int k = 1; k <= (2 * i - 1); k++) {
      stdout.write("*");
    }

    // Pindah ke baris berikutnya
    print("");
  }
}
