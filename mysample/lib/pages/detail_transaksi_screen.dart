import 'package:flutter/material.dart';

class DetailTransaksiScreen extends StatelessWidget {
  final String name;
  final String img;
  final int price;
  final String status;
  final String date;

  const DetailTransaksiScreen({
    super.key,
    required this.name,
    required this.img,
    required this.price,
    required this.status,
    required this.date,
  });

  String formatRupiah(int harga) {
    return 'Rp${harga.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match.group(1)}.',
    )}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Transaksi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              img,
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 16),

            Text(
              name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text('Tanggal: $date'),

            const SizedBox(height: 8),

            Text('Status: $status'),

            const SizedBox(height: 8),

            Text(
              'Total: ${formatRupiah(price)}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}