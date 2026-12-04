import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Calculator App',
      home: CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  CalculatorPageState createState() => CalculatorPageState();
}

class CalculatorPageState extends State<CalculatorPage> {
  // Controller untuk mengambil isi dari TextField
  TextEditingController controllerAngka1 = TextEditingController();
  TextEditingController controllerAngka2 = TextEditingController();

  // Variabel untuk menyimpan hasil teks
  String hasil = '';

  // Fungsi untuk melakukan perhitungan
  void hitung(String operasi) {
    String input1 = controllerAngka1.text;
    String input2 = controllerAngka2.text;

    // 1. Cek jika textField masih kosong
    if (input1.isEmpty || input2.isEmpty) {
      setState(() {
        hasil = 'Masukkan kedua angka!';
      });
      return;
    }

    // 2. Cek jika input bukan berupa angka
    double? angka1 = double.tryParse(input1);
    double? angka2 = double.tryParse(input2);

    if (angka1 == null || angka2 == null) {
      setState(() {
        hasil = 'Input harus berupa angka!';
      });
      return;
    }

    // 3. Cek jika pembagian dengan angka 0
    if (operasi == '÷' && angka2 == 0) {
      setState(() {
        hasil = 'Tidak dapat membagi dengan nol!';
      });
      return;
    }

    double total = 0;

    // Hitung berdasarkan tombol operasi yang ditekan
    if (operasi == '+') {
      total = angka1 + angka2;
    } else if (operasi == '-') {
      total = angka1 - angka2;
    } else if (operasi == '×') {
      total = angka1 * angka2;
    } else if (operasi == '÷') {
      total = angka1 / angka2;
    }

    // Tampilkan hasil ke layar menggunakan setState
    setState(() {
      // Cek agar jika hasil angka bulat tidak muncul .0 di belakangnya
      if (total % 1 == 0) {
        hasil = total.toInt().toString();
      } else {
        hasil = total.toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SIMPLE CALCULATOR'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            // TextField Angka Pertama[cite: 1]
            TextField(
              controller: controllerAngka1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Angka pertama',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),

            // TextField Angka Kedua[cite: 1]
            TextField(
              controller: controllerAngka2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Angka kedua',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            // 4 Tombol Operasi[cite: 1]
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    hitung('+');
                  },
                  child: Text('+', style: TextStyle(fontSize: 20)),
                ),
                ElevatedButton(
                  onPressed: () {
                    hitung('-');
                  },
                  child: Text('−', style: TextStyle(fontSize: 20)),
                ),
                ElevatedButton(
                  onPressed: () {
                    hitung('×');
                  },
                  child: Text('×', style: TextStyle(fontSize: 20)),
                ),
                ElevatedButton(
                  onPressed: () {
                    hitung('÷');
                  },
                  child: Text('÷', style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            SizedBox(height: 30),

            // Text Widget untuk menampilkan hasil[cite: 1]
            Text(
              'Hasil:',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              hasil,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}