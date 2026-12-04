void main() {
  List<Map<String, dynamic>> dataSiswa = [
  {
    'nama': 'Andi',
    'umur': 16,
    'jurusan': 'RPL',
    'kelas': 'XI RPL A',
    'aktif': true
  },
  {
    'nama': 'Achmad',
    'umur': 15,
    'jurusan': 'RPL',
    'kelas': 'XI RPL A',
    'aktif': true
  },
  ];
  
  print(dataSiswa);
  print('================================');
  for (var bio in dataSiswa) {
    print("Nama : ${bio['nama']}");
    print("Umur : ${bio['umur']}");
    print("Status : ${bio['aktif']}");
  print('================================');
  }

  print('Pakai Foreach');
  dataSiswa.forEach((siswa) {
    print("Nama : ${siswa['nama']}");
    print("Umur : ${siswa['umur']}");
    print("Status : ${siswa['aktif']}");
    print('================================');
  });

  List<Map<String, dynamic>> dataAndi = dataSiswa
  .where((siswa) => siswa['nama'] == 'Andi')
  .toList();

  dataAndi.forEach((data) {
    print('Data Andi saja');
    print("Nama : ${data['nama']}");
    print("Umur : ${data['umur']}");
    print("Status : ${data['aktif']}");
    print('================================');
  });

  Map<String, dynamic> bio = {
    'nama': 'Andi',
    'umur': 16,
    'jurusan': 'RPL',
    'kelas': 'XI RPL A',
    'aktif': true
  };
  print('Pakai forEach');
  bio.forEach((key, value) => print('$key : $value'));
}