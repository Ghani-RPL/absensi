void main() {
  String user = 'Ghani';
  String password = '1234';
  String pesan = user == 'Admin' && password == '1234' ? 'Login Berhasil' : 'Login Gagal';
  print(pesan);

  if (user == 'Admin' && password == '1234') {
    print('Login Berhasil');
  } else {
    print('Login Gagal');
  }
}