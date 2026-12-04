import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProductGrid extends StatefulWidget {
  const ProductGrid({super.key});

  @override
  State<ProductGrid> createState() => _ProductGridState();
}

class _ProductGridState extends State<ProductGrid> {
  List products = [];
  bool isLoading = true; // Tambahkan state loading

  Future<void> fetchProduct() async {
    try {
      Uri url = Uri.parse('https://fakestoreapi.com/products');
      final response = await http.get(url);
      final data = jsonDecode(response.body);

      setState(() {
        products = data;
        isLoading = false; // Matikan loading setelah data didapat
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      // Bisa tambahkan penanganan error di sini jika perlu
    }
  }

  @override
  void initState() {
    super.initState();
    fetchProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Warna latar belakang yang lembut
      appBar: AppBar(
        title: const Text(
          'Product Grid',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1, // Beri sedikit bayangan pada AppBar
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(), // Tampilkan spinner saat memuat
            )
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Jumlah kolom
                childAspectRatio: 0.65, // Rasio tinggi-lebar card
                crossAxisSpacing: 12, // Jarak antar kolom
                mainAxisSpacing: 12, // Jarak antar baris
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                final rating = product['rating']['rate'].toString();
                final count = product['rating']['count'].toString();

                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ----- BAGIAN GAMBAR -----
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Container(
                            color: Colors.white,
                            padding: const EdgeInsets.all(12),
                            width: double.infinity,
                            child: Image.network(
                              product['image'],
                              fit: BoxFit.contain, // Agar gambar tidak terpotong
                            ),
                          ),
                        ),
                      ),
                      
                      // ----- BAGIAN TEKS & DETAIL -----
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Judul Produk
                            Text(
                              product['title'],
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis, // ... jika kepanjangan
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 6),
                            
                            // Harga Produk
                            Text(
                              '\$${product['price'].toString()}',
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w900,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            
                            // Rating
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  rating,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '($count)',
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}