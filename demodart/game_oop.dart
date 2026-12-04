// dalam game kita punya class : Hero
// atributnya :
// - nama wajib
// - postur
// - skill
// - ulti
// - nyawa
// behavior / fungsi :
// - jalan
// - lari
// - lompat
// - menyerang

class Hero {
  String? nama;
  double? tinggi;
  String? skill;
  String? ulti;
  double _hp; // underscore artinya private

  Hero(this.nama, this._hp, {this.tinggi, this.skill, this.ulti});

  // getter nyawa / mengambil informasi nyawa
  double get hp => _hp;

  // setter pengatur nilai nyawa
  set hp(double value) {
    _hp = value < 0 ? 0 : value;// kalo nyawa dikasih minus, dia reset ke 0
  }

  void healing(int healing) => _hp += healing;

  void jalan() => print('Hero $nama berjalan');
  void lari() => print('Hero $nama berlari');
  void lompat() => print('Hero $nama melompat');
  void nyerang() => print('Hero $nama menyerang');
  //setter untuk megolah nyawa
  void kenaSerang(int damage) {
    // _hp = _hp - damage;
    _hp -= damage;

    if(_hp < 0) {// kalo pengurangannya menghasilkan minus maka reset
      _hp = 0;
    }
  }
}

class Warrior extends Hero {// warrioir memiliki atribut dan fungsi dari hero
  // karena hero itu punya constructor, maka buat juga untuk warrior
  Warrior(String nama, double hp) : super(nama, hp);

  @override // tanda fungsi ini dari super class
  void nyerang() { // dapat perilaku dari super class hero
    // TODO: implement nyerang
    super.nyerang();
  }

  @override
  void jalan() {
    // TODO: implement jalan
    super.jalan();
  }

  @override
  void lompat() {
    // TODO: implement lompat
    super.lompat();
  }

  @override
  void kenaSerang(int damage) {
    // TODO: implement kenaSerang
    super.kenaSerang(damage);
  }

}

class Mage extends Hero {
  Mage(String nama, double hp) : super(nama, hp);
}

void main() {
  // var player1 = Hero("Jumbo", 158, skill: "Poop Buddy", ulti: "Poop Explosion", hp: 67)
  // ..lari()
  // ..menyerang();
  // print('Jumbo Menggunakan ${player1.ulti}');
  // print('Iya iya tinggi gw ${player1.tinggi}');

  var player = Hero('Spiderman', 1000);
  player.jalan();
  var npc = Hero('Venom', 1500);
  npc.nyerang();
  player.kenaSerang(500);
  print('Nyawa ${player.nama} tersisa ${player._hp}');
  player.healing(200);

  var thor = Warrior("Thor", 5000);
  thor.jalan();
  var wanda = Mage('Wanda', 4000);
  wanda.lari();
}