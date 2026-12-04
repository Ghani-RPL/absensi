Stream<int> hitungAngka(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(seconds: 1)); // Simulate a delay
    yield i; // Emit the current number
  }
}

Future<void> main() async {
  hitungAngka(5).listen((angka) {
    print('Angka ke-$angka');
  });
  await for (int angka in hitungAngka(5)) {
    print('Angka ke-$angka (await for)');
    if (angka == 3) {
      print('Mendapatkan angka 3, menghentikan stream.');
      break; // Stop the stream when angka is 3
    }
  }
}