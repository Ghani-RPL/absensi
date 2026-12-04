void main() {
  int a = 10;
  int b = 3;

  // string ke double
  double piDouble = double.parse('3.14');
  print('hasil ganti teks ke angka $piDouble');

  // angka ke teks
  String teksA = a.toString();
  print('jadikan angka menjadi teks $teksA');

  // int ke double
  var c = a.toDouble();
  print('angka a sekarang jadi double $c \n');

  print('$a + $b = ${a + b}');
  print('$a - $b = ${a - b}');
  print('$a * $b = ${a * b}');
  print('$a / $b = ${a / b}');
  print('$a ~/ $b = ${a ~/ b}');
  print('$a % $b = ${a % b}\n');

  // penugasan
  print('$a + $b = ${a += b}');
  print('$a - $b = ${a -= b}\n');

  // perbandingan <, >, <=, >=, ==,
  print('$a > $b adalah ${a > b}');
  print('$a >= $b adalah ${a >= b}');
  print('$a <= $b adalah ${a <= b}');
  print('$a == $b adalah ${a == b}\n');

  // logika
  bool cerah = true;
  bool punyaUang = false;
  print('boleh main? ${cerah && punyaUang}');
  print('boleh main? ${cerah && !punyaUang}');
}
