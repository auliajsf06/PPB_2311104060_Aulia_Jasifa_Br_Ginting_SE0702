import 'dart:io';

void main() {
  // Program untuk mengecek bilangan prima
  stdout.write("Masukkan bilangan: ");
  int angka = int.parse(stdin.readLineSync()!);

  if (apakahPrima(angka)) {
    print("bilangan prima");
  } else {
    print("bukan bilangan prima");
  }
}

// Fungsi untuk mengecek apakah bilangan prima atau bukan
bool apakahPrima(int n) {
  if (n <= 1) {
    return false;
  }

  for (int i = 2; i <= n ~/ 2; i++) {
    if (n % i == 0) {
      return false;
    }
  }

  return true;
}
