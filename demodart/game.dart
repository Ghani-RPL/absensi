class Hero {
  String nama;
  int hp;
  int attactPoint;

  Hero(this.nama, this.hp, this.attactPoint);

  void attact(Hero musuh) {
    print("$nama menyerang");
  }
}

class Warrior extends Hero {
  Warrior(String nama, int hp, int attactPoint) : super(nama, hp, attactPoint);

  @override
  void attact(Hero musuh) {
    musuh.hp -= attactPoint;
    print("$nama menyerang dengan pedang");
  }
}

class Mage extends Hero {
  Mage(String nama, int hp, int attactPoint) : super(nama, hp, attactPoint);

  @override
  void attact(Hero musuh) {
    print("$nama menyerang dengan sihir");
  }
}

class Archer extends Hero {
  Archer(String nama, int hp, int attactPoint) : super(nama, hp, attactPoint);

  @override
  void attact(Hero musuh) {
    print("$nama menyerang dengan panah");
  }
}

void main() {
  var warrior = Warrior("Fredrin", 3000, 200);
  var mage = Mage("Jokowi", 81, 150);
  var archer = Archer("Legolas", 1000, 180);
  // Fredrin.info();
  // Fredrin.attact();

  // mage.info();
  // mage.attact();

  // archer.info();
  // archer.attact();

  List<Hero> listHero = [
    warrior, mage, archer
  ];

  for (var hero in listHero) {
    hero.attact(warrior);
    hero.attact(mage);
    hero.attact(archer);
  }
}