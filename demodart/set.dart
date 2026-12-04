void main() {
  Set<int> nomorUndian = {23, 9, 14, 25};
  print(nomorUndian);
  // memanggil data dari set
  print(nomorUndian.elementAt(2)); // true
  // menambahkan data ke set
  nomorUndian.add(40);
  print(nomorUndian);
  // menghapus data dari set
  nomorUndian.remove(25);
  print(nomorUndian);
  // menampilkan satu persatu
  print('Undian yang masuk:');
  for (var undian in nomorUndian) {
    print('- nomor $undian');
  }
  print('Tampilan dengan forEach:');
  nomorUndian.forEach((undian) {
    print('- nomor $undian');
  });
}