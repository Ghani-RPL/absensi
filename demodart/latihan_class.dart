// buatlah class baru tentang laptop
// berisi property dan behaviournya

// lalu buat objek baru dengan nama :
// - laptopLenovo
// - laptopAsus
// - laptopDell

// panggil masing-masing behaviour dari objek :
// menyala, mati, mengisiDaya

// ganti property dari masing-masing objek seperti :
// warna, spesifikasi, dll

// class Laptop {
//   String warna = 'abu-abu';
//   String merek = 'Lenovo, Asus, Dell';
//   String tipe = 'IDEAPAD Slim 3i';
//   bool isRunning = false;
//   String spesifikasi = 'Intel Core i7, RAM 16GB, SSD 1024GB';

//   void menyala() => isRunning = true;
//   void mati() => isRunning = false;
//   void mengisiDaya() => print('Mengisi daya...');
// }

// void main() {
//   var laptopLenovo = Laptop();
//   var laptopAsus = Laptop();
//   var laptopDell = Laptop();
//   print(
//     'Laptop Lenovo: ${laptopLenovo.merek}, Warna: ${laptopLenovo.warna}, Tipe: ${laptopLenovo.tipe}',
//   );
//   print(
//     'Laptop Asus: ${laptopAsus.merek}, Warna: ${laptopAsus.warna}, Tipe: ${laptopAsus.tipe}',
//   );
//   print(
//     'Laptop Dell: ${laptopDell.merek}, Warna: ${laptopDell.warna}, Tipe: ${laptopDell.tipe}',
//   );

//   laptopLenovo.menyala();
//   print('Laptop Lenovo menyala: ${laptopLenovo.isRunning}');
//   laptopAsus.menyala();
//   print('Laptop Asus menyala: ${laptopAsus.isRunning}');
//   laptopDell.menyala();
//   print('Laptop Dell menyala: ${laptopDell.isRunning}');

//   laptopLenovo.mati();
//   print('Laptop Lenovo mati: ${laptopLenovo.isRunning}');
//   laptopAsus.mati();
//   print('Laptop Asus mati: ${laptopAsus.isRunning}');
//   laptopDell.mati();
//   print('Laptop Dell mati: ${laptopDell.isRunning}');

//   laptopLenovo.mengisiDaya();
//   laptopAsus.mengisiDaya();
//   laptopDell.mengisiDaya();

//   laptopLenovo.warna = 'abu-abu';
//   laptopAsus.warna = 'hitam';
//   laptopDell.warna = 'hitam';

//   laptopLenovo.spesifikasi = 'Intel Core i7, RAM 16GB, SSD 1024GB';
//   laptopAsus.spesifikasi = 'ryzen 5, RAM 16GB, SSD 1024GB';
//   laptopDell.spesifikasi = 'gtx 1050, RAM 16GB, SSD 1024GB';

//   print(
//     'Laptop Lenovo: ${laptopLenovo.merek}, Warna: ${laptopLenovo.warna}, Tipe: ${laptopLenovo.tipe}, Spesifikasi: ${laptopLenovo.spesifikasi}',
//   );
//   print(
//     'Laptop Asus: ${laptopAsus.merek}, Warna: ${laptopAsus.warna}, Tipe: ${laptopAsus.tipe}, Spesifikasi: ${laptopAsus.spesifikasi}',
//   );
//   print(
//     'Laptop Dell: ${laptopDell.merek}, Warna: ${laptopDell.warna}, Tipe: ${laptopDell.tipe}, Spesifikasi: ${laptopDell.spesifikasi}',
//   );
// }

class Laptop {
  String? merek;
  String? warna = 'Abu-Abu';
  double? ram = 8.0;
  double? storage = 512.0;
  String? tipe;

  Laptop(
    String? merek, {
    String? warna,
    String? tipe,
  }) {
    this.merek = merek;
    this.warna = warna;
    this.tipe = tipe;
  }

  void menyala() => print('Laptop $merek menyala');
}

void main() {
  var laptopTeman = Laptop ('macbook', warna: 'Silver',  tipe: 'Macbook Pro');
  laptopTeman.menyala();
  var laptopAji = Laptop ('Lenovo');
  laptopAji.menyala();

  var laptopKu = Laptop('Lenovo');
  laptopKu.warna = 'Hitam';
  laptopKu.menyala();
  print('Warna Laptop: ${laptopKu.warna}');
  // cascade operator untuk identifikasi awal
  var laptopDia = Laptop('Asus')
    ..warna = 'Abu-Abu'
    ..menyala();
  print('Warna Laptop: ${laptopDia.warna}');
}