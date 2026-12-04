import 'package:flutter/material.dart';

import '../data/dummy/dummy_cart.dart';
import '../data/models/model_cart_item.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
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
    return 'Rp ${harga.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        )}';
  }

  // =========================
  // TOTAL BELANJA
  // =========================
  int get totalBelanja {
    int total = 0;

    for (CartItem item in cartItems) {
      total += item.harga * item.jumlah;
    }

    return total;
  }

  // =========================
  // JUMLAH SEMUA BARANG
  // =========================
  int get jumlahItem {
    int jumlah = 0;

    for (CartItem item in cartItems) {
      jumlah += item.jumlah;
    }

    return jumlah;
  }

  // =========================
  // TAMBAH JUMLAH
  // =========================
  void tambahJumlah(int index) {
    setState(() {
      cartItems[index].jumlah++;
    });
  }

  // =========================
  // KURANGI JUMLAH
  // =========================
  void kurangJumlah(int index) {
    if (cartItems[index].jumlah <= 1) {
      return;
    }

    setState(() {
      cartItems[index].jumlah--;
    });
  }

  // =========================
  // HAPUS ITEM
  // =========================
  void hapusItem(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: cardColor,

          title: const Text(
            'Hapus Produk?',
            style: TextStyle(
              color: textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: const Text(
            'Apakah kamu yakin ingin menghapus produk ini dari keranjang?',
            style: TextStyle(
              color: textSecondary,
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  cartItems.removeAt(index);
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(
                    content: Text('Produk dihapus dari keranjang'),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),

              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  // =========================
  // CHECKOUT
  // =========================
  void checkout() {
    if (cartItems.isEmpty) {
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: cardColor,

          title: const Text(
            'Konfirmasi Checkout',
            style: TextStyle(
              color: textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Total pembayaran:',
                style: TextStyle(
                  color: textSecondary,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                formatRupiah(totalBelanja),
                style: const TextStyle(
                  color: textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                '$jumlahItem barang',
                style: const TextStyle(
                  color: textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  cartItems.clear();
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Checkout berhasil! Pesanan sedang diproses.',
                    ),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),

              child: const Text('Checkout'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // =========================
      // APP BAR
      // =========================
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Keranjang',
              style: TextStyle(
                color: textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              '$jumlahItem barang',
              style: const TextStyle(
                color: textSecondary,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          // =========================
          // DAFTAR PRODUK
          // =========================
          Expanded(
            child: cartItems.isEmpty
                ? _emptyCart()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),

                    itemCount: cartItems.length,

                    itemBuilder: (context, index) {
                      final item = cartItems[index];

                      return _cartItemCard(
                        item,
                        index,
                      );
                    },
                  ),
          ),

          // =========================
          // TOTAL BELANJA
          // =========================
          if (cartItems.isNotEmpty)
            _checkoutSection(),
        ],
      ),
    );
  }

  // =========================
  // CARD PRODUK
  // =========================
  Widget _cartItemCard(
    CartItem item,
    int index,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(12),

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

      child: Column(
        children: [
          // =========================
          // PRODUK
          // =========================
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar
              Container(
                width: 88,
                height: 88,

                decoration: BoxDecoration(
                  color: const Color(0xFF303036),
                  borderRadius: BorderRadius.circular(14),
                ),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),

                  child: Image.network(
                    item.gambar,

                    width: 88,
                    height: 88,

                    fit: BoxFit.cover,

                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.grey,
                        size: 30,
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Informasi
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nama
                    Text(
                      item.nama,

                      maxLines: 2,

                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        color: textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 7),

                    // Harga satuan
                    Text(
                      formatRupiah(item.harga),

                      style: const TextStyle(
                        color: Color(0xFF72A7FF),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Quantity
                    Row(
                      children: [
                        // Tombol -
                        _quantityButton(
                          icon: Icons.remove,
                          onPressed: item.jumlah > 1
                              ? () {
                                  kurangJumlah(index);
                                }
                              : null,
                        ),

                        const SizedBox(width: 12),

                        Text(
                          '${item.jumlah}',

                          style: const TextStyle(
                            color: textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Tombol +
                        _quantityButton(
                          icon: Icons.add,
                          onPressed: () {
                            tambahJumlah(index);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Tombol hapus
              IconButton(
                onPressed: () {
                  hapusItem(index);
                },

                icon: const Icon(
                  Icons.delete_outline,
                  color: Color(0xFFFF7279),
                  size: 22,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Garis
          Container(
            height: 1,
            color: Colors.white.withValues(alpha: 0.06),
          ),

          const SizedBox(height: 10),

          // =========================
          // SUBTOTAL
          // =========================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              const Text(
                'Subtotal',
                style: TextStyle(
                  color: textSecondary,
                  fontSize: 12,
                ),
              ),

              Text(
                formatRupiah(
                  item.harga * item.jumlah,
                ),

                style: const TextStyle(
                  color: textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================
  // TOMBOL JUMLAH
  // =========================
  Widget _quantityButton({
    required IconData icon,
    required VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: 32,
      height: 32,

      child: Material(
        color: Colors.white.withValues(alpha: 0.06),

        borderRadius: BorderRadius.circular(9),

        child: InkWell(
          onTap: onPressed,

          borderRadius: BorderRadius.circular(9),

          child: Icon(
            icon,
            size: 17,
            color: onPressed == null
                ? Colors.grey.shade700
                : textPrimary,
          ),
        ),
      ),
    );
  }

  // =========================
  // BAGIAN TOTAL + CHECKOUT
  // =========================
  Widget _checkoutSection() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        16,
        14,
        16,
        16,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFF212025),

        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.06),
          ),
        ),
      ),

      child: SafeArea(
        top: false,

        child: Column(
          children: [
            // Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'Total Belanja',
                      style: TextStyle(
                        color: textSecondary,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      '$jumlahItem barang',
                      style: const TextStyle(
                        color: textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),

                Text(
                  formatRupiah(totalBelanja),

                  style: const TextStyle(
                    color: textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Checkout
            SizedBox(
              width: double.infinity,
              height: 48,

              child: ElevatedButton(
                onPressed: checkout,

                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,

                  elevation: 0,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                child: const Text(
                  'Checkout',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // KERANJANG KOSONG
  // =========================
  Widget _emptyCart() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Container(
              width: 90,
              height: 90,

              decoration: BoxDecoration(
                color: primaryColor.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),

              child: const Icon(
                Icons.shopping_cart_outlined,
                color: Color(0xFF72A7FF),
                size: 44,
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              'Keranjang masih kosong',
              style: TextStyle(
                color: textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 7),

            const Text(
              'Yuk pilih produk yang ingin kamu beli.',
              textAlign: TextAlign.center,

              style: TextStyle(
                color: textSecondary,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}