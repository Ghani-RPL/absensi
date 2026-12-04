Future<String> unduhGambar() async {
  await Future.delayed(Duration(seconds: 2));
  return "Gambar Berhasil di unduh";
}

void main() async {
  String hasil = await unduhGambar();
  print(hasil);
}