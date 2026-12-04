import 'package:flutter/material.dart';

class MallScreen extends StatelessWidget {
  const MallScreen({super.key});

  final List<Map<String, String>> toko = const [
    {
      'nama': 'Urban Outfit',
      'lokasi': 'Jakarta',
      'rating': '4.8',
      'gambar':
          'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=500',
    },
    {
      'nama': 'Tech Store',
      'lokasi': 'Jakarta',
      'rating': '4.7',
      'gambar':
          'https://images.unsplash.com/photo-1498049794561-7780e7231661?w=500',
    },
    {
      'nama': 'Sneaker Hub',
      'lokasi': 'Bandung',
      'rating': '4.9',
      'gambar':
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500',
    },
    {
      'nama': 'Coffee Shop',
      'lokasi': 'Bekasi',
      'rating': '4.8',
      'gambar':
          'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=500',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Mall',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'Temukan toko favoritmu',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: GridView.builder(
              itemCount: toko.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: const Color(0xff242127),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(15),
                        ),
                        child: Image.network(
                          toko[index]['gambar']!,
                          height: 120,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              toko[index]['nama']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              toko[index]['lokasi']!,
                              style: const TextStyle(
                                color: Colors.grey,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  size: 16,
                                  color: Colors.amber,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  toko[index]['rating']!,
                                  style: const TextStyle(
                                    color: Colors.white,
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
          ),
        ],
      ),
    );
  }
}