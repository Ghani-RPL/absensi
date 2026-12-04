// Nama       : Aritomo Kin Ghani
// Kelas      : 10 RPL A
// Challenge  : 3 - Kalkulator Sederhana

double hitung(double angka1, double angka2, String operator) {
  switch (operator) {
    case '+':
      return angka1 + angka2;

    case '-':
      return angka1 - angka2;

    case '*':
      return angka1 * angka2;

    case '/':
      if (angka2 == 0) {
        return 0;
      }
      return angka1 / angka2;

    default:
      return 0;
  }
}

void main() {
  double angka1 = 20;
  double angka2 = 5;
  String operator = '*';

  if (operator == '/' && angka2 == 0) {
    print('Tidak bisa membagi dengan 0');
  } else {
    double hasil = hitung(angka1, angka2, operator);

    print('Angka pertama : $angka1');
    print('Operator      : $operator');
    print('Angka kedua   : $angka2');
    print('Hasil         : $hasil');
  }
}

// Penjelasan:
// 1. Program menggunakan variable angka1, angka2, dan operator untuk menyimpan data.
// 2. Function hitung() digunakan untuk melakukan operasi matematika.
// 3. Switch menentukan operasi +, -, *, atau / dan if digunakan untuk mengecek pembagian dengan 0.