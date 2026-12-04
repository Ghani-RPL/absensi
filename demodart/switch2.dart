import 'dart:io';

void main () {
  stdout.write('Masukkan kode mapel : ');
  var mapel = stdin.readLineSync();

  String namaMapel = switch (mapel) {
    'MTK' => 'Matematika',
    'IND' => 'Bahasa Indonesia',
    'BDY' => 'Seni Budaya',
    'PKN' => 'Pendidikan Kewarganegaraan',
    _ => 'tidak ada',
  };

  print('kode mapel $mapel adalah $namaMapel');
}