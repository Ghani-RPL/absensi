Future<String> ambilDataPesanan() {
  return Future.delayed(Duration(seconds: 3), () {
    return 'Pesanan: Kopi susu';
  });
}

Future<void> main() async {
  print('Tugas 1');
  print('Tugas 2');
  print('Tugas 3');

  print('Mulai mengunduh file...');

  print('Sambil menunggu, scroll tiktok');
  print('Selesai');

  print('Membuat Pesanan Kopi');
  ambilDataPesanan().then((pesanan) {
    print('Data ditrtima : $pesanan');
  });

  print('Sambil menunggu, scroll tiktok lagi');

  print('Pesanan pakai async await');
  String hasil = await ambilDataPesanan();
  print('Data ditrtima : $hasil');
  print('Sambil menunggu, scroll tiktok lagi');
}