class Mobil {
  // State / Data / Properti
  String warna = 'Abu-Abu';
  String merek = 'Toyota';
  bool isRunning = false;
  int tahun = 2020;
  double kapasitasBahanBakar = 15.5;
  double kapasitasBahanOli = 6.5;
  double kecepatanMaksimal = 300.0;

  // method / behavior / function
  void maju() => print('Mobil $merek berwarna $warna tahun $tahun');

  void klakson() => print('Telolet... Telolet...');
}

void main() {
  var mobilSaya = Mobil();
  print('Mobil saya ${mobilSaya.merek}');
  mobilSaya.warna = 'biru';
  mobilSaya.maju();
  mobilSaya.klakson();
}