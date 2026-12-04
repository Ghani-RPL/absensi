// ===========================
// KELOMPOK 7 - LIST HERO

abstract class Hero {
  String nama;
  int hp;
  int attackPoint;

  Hero(this.nama, this.hp, this.attackPoint);

  // Abstract method
  void attack();

  // Menampilkan informasi hero
  void info() {
    print("Nama   : $nama");
    print("HP     : $hp");
    print("Attack : $attackPoint");
  }
}

class Warrior extends Hero {
  Warrior(String nama) : super(nama, 3000, 250);

  @override
  void attack() {
    print("$nama menebas musuh!");
  }
}

class Mage extends Hero {
  Mage(String nama) : super(nama, 2200, 350);

  @override
  void attack() {
    print("$nama petir!");
  }
}

class Archer extends Hero {
  Archer(String nama) : super(nama, 2500, 280);

  @override
  void attack() {
    print("$nama memanah musuh!");
  }
}

// ==========================================
// MAIN PROGRAM - KELOMPOK 7
// ==========================================

void main() {
  // Membuat List<Hero>
  List<Hero> daftarHero = [
    Warrior("Alucard"),
    Mage("Eudora"),
    Archer("Miya"),
  ];

  // Menampilkan daftar hero
  print("DAFTAR HERO");

  for (Hero hero in daftarHero) {
    print(hero.nama);
  }
}