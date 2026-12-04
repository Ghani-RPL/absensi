void main() {
  var akses = 'Operator';

  switch (akses) {
    case 'Admin':
      print('Akses anda admin');
      break;
    case 'Kasir':
      print('Akses anda kasir');
    case 'Operator':
      print('Akses anda operator');
    default:
      print('Selamat datang');
  }
}