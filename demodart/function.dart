void main() {
  void sapaPengguna() {
    print('Hallo');
  }
  // memanggil fungsi

  int p = 20;
  int l = 10;
  sapaPengguna();

  int hitungLuasPersegi(int panjang, int lebar){
    return panjang * lebar;
  }

  print('Luas persegi dengan p: 20 dan l: 10 adalah = ${hitungLuasPersegi(20, 10)}');

  int luasPersegi = hitungLuasPersegi(20, 10);
  print('Luas persegi dengan p: $p dan l: $l adalah = $luasPersegi');

  int luasPersegi2 = hitungLuasPersegi(20, 10);
  print('Luas persegi dengan p: $p dan l: $l adalah = $luasPersegi2');

  void perkenalanDiri([String? nama, int? umur]) {
    String sapaan = 'Halo $nama';
    if (umur != null) {
      print('$sapaan, dan $umur tahun.');
    }
    print(sapaan);
  }

  perkenalanDiri('budi');
  perkenalanDiri('Andi, 25');

  // ational positional (tidak wajib urut)
  void buatPesanan(
    String tujuan, // tujuan dan berat wajib diisi, harus urut
    double berat, {
    String kurir = 'Reguler', // uang yang ada datanya, jadi data awal
    bool asuransi = false,
    required String pengirim,
    String? catatan
  }) {
    print('kirim ke : $tujuan');
    print('berat barang : ${berat}kg');
    print('kurir : $kurir');
    print('asuransi : ${asuransi ? 'ya' : 'tidak'}');
    print('====================');
  }

  buatPesanan('medan', 1.5, pengirim: 'Andi', catatan: 'kirim cepat');
  }