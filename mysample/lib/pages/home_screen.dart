import 'package:flutter/material.dart';
import 'package:mysample/pages/chat_screen.dart';

import '../data/dummy/dummy_kategori.dart';
import '../data/dummy/dummy_produk.dart';
import '../data/models/model_produk.dart';

import 'detail_product_screen.dart';
import 'cart_page.dart';

// =========================
// HOME PAGE
// =========================

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // =========================
      // APP BAR
      // =========================
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          // =========================
          // TOMBOL CHAT
          // =========================
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ChatScreen(),
                ),
              );
            },
            icon: const Icon(Icons.chat_outlined),
          ),

          // =========================
          // TOMBOL KERANJANG
          // =========================
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartPage(),
                ),
              );
            },
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),

      // =========================
      // BODY
      // =========================
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =========================
              // KATEGORI
              // =========================
              Text(
                'Kategori',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              SizedBox(height: 12),

              SizedBox(
                height: 115,
                child: ListView.builder(
                  // Menentukan arah scroll
                  scrollDirection: Axis.horizontal,

                  // Menentukan jumlah item
                  itemCount: categories.length,

                  itemBuilder: (context, index) {
                    final category = categories[index];

                    return Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // =========================
                          // KOTAK GAMBAR KATEGORI
                          // =========================
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),

                            alignment: Alignment.center,

                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                category.image,
                                width: 48,
                                height: 48,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),

                          // Jarak gambar dan nama
                          const SizedBox(height: 8),

                          // Nama kategori
                          Text(
                            category.name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // =========================
              // PRODUK TERBARU
              // =========================

              SizedBox(height: 20),

              Text(
                'Produk Terbaru',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              SizedBox(height: 12),

              GridView.builder(
                shrinkWrap: true,

                // Menentukan jumlah produk
                itemCount: products.length,

                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  // Jumlah kolom
                  crossAxisCount: 2,

                  // Jarak horizontal
                  crossAxisSpacing: 12,

                  // Jarak vertikal
                  mainAxisSpacing: 12,
                ),

                itemBuilder: (context, index) {
                  final product = products[index];

                  // Menampilkan produk
                  return _productItemView(
                    product,
                    context,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =========================
  // ITEM PRODUK
  // =========================

  Widget _productItemView(
    Product product,
    BuildContext context,
  ) {
    return Card(
      elevation: 2,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),

      clipBehavior: Clip.antiAlias,

      child: InkWell(
        borderRadius: BorderRadius.circular(12),

        // =========================
        // KETIKA PRODUK DITEKAN
        // =========================
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailProductScreen(
                product: product,
              ),
            ),
          );
        },

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =========================
            // GAMBAR PRODUK
            // =========================

            Expanded(
              child: Image.network(
                product.image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            // =========================
            // INFORMASI PRODUK
            // =========================

            Padding(
              padding: const EdgeInsets.all(10),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama produk
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Harga produk
                  Text(
                    'Rp ${product.price}',

                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Rating
                  const Row(
                    children: [
                      Icon(
                        Icons.star,
                        size: 16,
                        color: Colors.orange,
                      ),

                      SizedBox(width: 4),

                      Text('4.8'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}