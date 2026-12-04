import 'package:flutter/material.dart';
import 'package:mysample/data/dummy/dummy_transaksi.dart';
import 'package:mysample/widgets/my_app_bar.dart';
import 'package:mysample/pages/transaksi_lacak_screen.dart';
import 'package:mysample/pages/transaksi_nilai_screen.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  // =========================
  // WARNA
  // =========================
  static const Color primaryColor = Color(0xFF1455B8);
  static const Color backgroundColor = Color(0xFF19181D);
  static const Color cardColor = Color(0xFF26252B);
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFF9B98A3);

  // =========================
  // FORMAT RUPIAH
  // =========================
  String formatRupiah(int harga) {
    return 'Rp${harga.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match.group(1)}.',
    )}';
  }

  // =========================
  // WARNA STATUS
  // =========================
  Color _getStatusColor(String status) {
    final lower = status.toLowerCase();

    switch (lower) {
      case 'selesai':
      case 'berhasil':
        return const Color(0xFF193523);

      case 'dikemas':
      case 'diproses':
      case 'dikirim':
        return const Color(0xFF3A2D19);

      case 'batal':
      case 'gagal':
        return const Color(0xFF3A2023);

      default:
        return const Color(0xFF303036);
    }
  }

  // =========================
  // WARNA TEXT STATUS
  // =========================
  Color _getStatusTextColor(String status) {
    final lower = status.toLowerCase();

    switch (lower) {
      case 'selesai':
      case 'berhasil':
        return const Color(0xFF7DDF9C);

      case 'dikemas':
      case 'diproses':
      case 'dikirim':
        return const Color(0xFFFFB74D);

      case 'batal':
      case 'gagal':
        return const Color(0xFFFF7B82);

      default:
        return Colors.grey.shade300;
    }
  }

  // =========================
  // ICON STATUS
  // =========================
  IconData _getStatusIcon(String status) {
    final lower = status.toLowerCase();

    switch (lower) {
      case 'selesai':
      case 'berhasil':
        return Icons.check_circle_outline;

      case 'dikemas':
      case 'diproses':
        return Icons.inventory_2_outlined;

      case 'dikirim':
        return Icons.local_shipping_outlined;

      case 'batal':
      case 'gagal':
        return Icons.cancel_outlined;

      default:
        return Icons.info_outline;
    }
  }

  // =========================
  // TEXT TOMBOL
  // =========================
  String _getStatusText(String status) {
    final lower = status.toLowerCase();

    switch (lower) {
      case 'batal':
      case 'gagal':
      case 'selesai':
      case 'berhasil':
        return 'Beli Lagi';

      case 'dikirim':
        return 'Lacak';

      case 'dikemas':
      case 'diproses':
      default:
        return 'Lihat Detail';
    }
  }

  // =========================
  // NAVIGASI BERDASARKAN STATUS
  // =========================
  void nilaiProduk(dynamic item) {
    final status = item.status.toLowerCase();

    if (status == 'selesai' || status == 'berhasil') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TransaksiNilaiScreen(
            nama: item.nama,
            foto: item.foto,
            tanggal: item.tanggal,
          ),
        ),
      );
    } else if (status == 'dikirim') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TransaksiLacakScreen(
            nama: item.nama,
            foto: item.foto,
            status: item.status,
            tanggal: item.tanggal,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // AppBar kamu tetap dipakai
      appBar: const MyAppBar(),

      body: transactions.isEmpty
          ? _emptyTransaction()
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 20),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final item = transactions[index];

                return _transactionCard(item);
              },
            ),
    );
  }

  // =========================
  // CARD TRANSAKSI
  // =========================
  Widget _transactionCard(dynamic item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Padding(
        padding: const EdgeInsets.all(14),

        child: Column(
          children: [
            // =========================
            // HEADER
            // =========================
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon belanja
                Container(
                  width: 38,
                  height: 38,

                  decoration: BoxDecoration(
                    color: primaryColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: const Icon(
                    Icons.shopping_bag_outlined,
                    color: Color(0xFF72A7FF),
                    size: 20,
                  ),
                ),

                const SizedBox(width: 10),

                // Belanja + tanggal
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Belanja',
                        style: TextStyle(
                          color: textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        item.tanggal,
                        style: const TextStyle(
                          color: textSecondary,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),

                // Status
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    color: _getStatusColor(item.status),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getStatusIcon(item.status),
                        size: 13,
                        color: _getStatusTextColor(item.status),
                      ),

                      const SizedBox(width: 4),

                      Text(
                        item.status,
                        style: TextStyle(
                          color: _getStatusTextColor(item.status),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Garis pembatas
            Container(
              height: 1,
              color: Colors.white.withValues(alpha: 0.06),
            ),

            const SizedBox(height: 14),

            // =========================
            // PRODUK
            // =========================
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar produk
                Container(
                  width: 74,
                  height: 74,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color(0xFF303036),
                  ),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),

                    child: Image.network(
                      item.foto,
                      width: 74,
                      height: 74,
                      fit: BoxFit.cover,

                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.image_not_supported_outlined,
                          color: Colors.grey,
                          size: 28,
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Info produk
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.nama,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,

                        style: const TextStyle(
                          color: textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 7),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(6),
                        ),

                        child: const Text(
                          '1 barang',
                          style: TextStyle(
                            color: textSecondary,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // =========================
            // FOOTER
            // =========================
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Total
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Belanja',
                        style: TextStyle(
                          color: textSecondary,
                          fontSize: 10,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        formatRupiah(item.harga),
                        style: const TextStyle(
                          color: textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // Tombol
                Row(
                  children: [
                    SizedBox(
                      height: 36,

                      child: ElevatedButton(
                        onPressed: () {
                          nilaiProduk(item);
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,

                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        child: Text(
                          _getStatusText(item.status),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    // More button
                    Container(
                      width: 36,
                      height: 36,

                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.04),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.07),
                        ),
                      ),

                      child: IconButton(
                        onPressed: () {},

                        padding: EdgeInsets.zero,

                        icon: const Icon(
                          Icons.more_horiz,
                          color: Colors.grey,
                          size: 19,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // KETIKA TRANSAKSI KOSONG
  // =========================
  Widget _emptyTransaction() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Container(
            width: 80,
            height: 80,

            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),

            child: const Icon(
              Icons.receipt_long_outlined,
              size: 40,
              color: Color(0xFF72A7FF),
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            'Belum ada transaksi',
            style: TextStyle(
              color: textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Transaksi kamu akan muncul di sini',
            style: TextStyle(
              color: textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}