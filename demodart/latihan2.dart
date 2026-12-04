void main() {
  // ==========================================
  // CHALLENGE 1: Daftar Belanja
  // ==========================================
  print('=== Challenge 1 ===');
  // Asumsi awal daftar belanja berisi Minyak dan Telur
  List<String> daftarBelanja = ['Minyak', 'Telur'];
  
  // Tambah Gula
  daftarBelanja.add('Gula');
  
  // Hapus Minyak (menggunakan removeWhere seperti hint di soal)
  daftarBelanja.removeWhere((item) => item == 'Minyak');
  // Alternatif yang lebih singkat: daftarBelanja.remove('Minyak');
  
  // Tampilkan semua isi daftar belanja
  print('Daftar Belanja:');
  for (var barang in daftarBelanja) {
    print('- $barang');
  }

  // ==========================================
  // CHALLENGE 2: Map Nilai Siswa
  // ==========================================
  print('\n=== Challenge 2 ===');
  Map<String, int> dataNilai = {
    'Andi': 90,
    'Budi': 85,
    'Cici': 100,
  };

  // Tampilkan semua nilai sesuai format
  dataNilai.forEach((nama, nilai) {
    print('Nilai $nama adalah $nilai');
  });

  // ==========================================
  // CHALLENGE 3: List of Map Data Siswa
  // ==========================================
  print('\n=== Challenge 3 ===');
  List<Map<String, dynamic>> siswa = [
    {
      "nama": "Andi",
      "nilai": 90,
    },
    {
      "nama": "Budi",
      "nilai": 75,
    },
    {
      "nama": "Cici",
      "nilai": 82,
    },
  ];

  // 1. Tambahkan siswa baru Doni dengan nilai 88.
  siswa.add({
    "nama": "Doni",
    "nilai": 88,
  });

  // 2. Ubah nilai Budi menjadi 80.
  // Menggunakan perulangan (lebih aman jika kita tidak tahu index-nya)
  for (var data in siswa) {
    if (data['nama'] == 'Budi') {
      data['nilai'] = 80;
    }
  }

  // 3. Hapus data Cici.
  // Menggunakan removeWhere (lebih aman dan dinamis)
  siswa.removeWhere((data) => data['nama'] == 'Cici');

  // 4. Tampilkan seluruh data.
  print('Data Siswa Terupdate:');
  for (var data in siswa) {
    print('- Nama: ${data['nama']}, Nilai: ${data['nilai']}');
  }
}