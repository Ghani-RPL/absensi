class User {
  String name = '';
  int age = 0;

  void printInfo() {
    print('Nama: $name, Umur: $age');
  }
}

void main() {
  User? profile = null;
  profile
    ?..name = 'Aritomo Kin Ghani'
    ..age = 16
    ..printInfo();

  String? inputName;
  // kalau input kosong, maka nama player adalah 'Guest'
  String playerName = inputName ?? 'Guest';
  print('Nama pemain: $playerName');
}