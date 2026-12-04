void main() {
  List<String> namaSiswa = ['Andi', 'Budi', 'Caca'];
  // memanggil data bertdasarkan index
  print(namaSiswa[0]); // Andi
  print(namaSiswa[2]); // Caca
  // menambahkan data ke list
  namaSiswa.add('Deni');
  print(namaSiswa);
  // mengubah nama berdasarkan urutan
  namaSiswa[1] = 'Bambang';
  print(namaSiswa);
  // menghapus data
  namaSiswa.remove('Deni');
  print(namaSiswa);
}