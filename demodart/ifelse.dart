void main() {
  bool lulus = false;
  int nilai = 70;
  print('Nilai kamu : $nilai');

  if (nilai >= 90) {
    print('Predikat A (Istimewa)');
  } else if (nilai >= 80) {
    print('Predikat B (Bagus)');
  } else if (nilai >= 70) {
    print('Predikat C (Cukup)');
  } else {
    print('Predikat D (Kurang, ayo belajar lagi)');
  } 

  lulus = nilai >= 70 ? true : false;
  print('Dari nilai yang didapat, kelulusan kamu : $lulus');
}