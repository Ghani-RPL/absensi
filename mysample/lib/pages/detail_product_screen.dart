import 'package:flutter/material.dart';

import '../data/models/model_produk.dart';
import '../data/models/model_cart_item.dart';
import '../data/dummy/dummy_cart.dart';

import 'cart_page.dart';

class DetailProductScreen extends StatefulWidget {
  final Product product;

  const DetailProductScreen({
    super.key,
    required this.product,
  });

  @override
  State<DetailProductScreen> createState() => _DetailProductScreenState();
}

class _DetailProductScreenState extends State<DetailProductScreen> {
  // =========================
  // WARNA
  // =========================
  static const Color primaryColor = Color(0xFF1455B8);
  static const Color backgroundColor = Color(0xFF19181D);
  static const Color cardColor = Color(0xFF26252B);
  static const Color cardColor2 = Color(0xFF212025);

  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFF9B98A3);

  // =========================
  // STATE
  // =========================
  int quantity = 1;
  bool isFavorite = false;

  String selectedVariant = 'Default';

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
  // TAMBAH KE KERANJANG
  // =========================
  void tambahKeKeranjang() {
    final product = widget.product;

    // Cek apakah produk sudah ada di keranjang
    int index = cartItems.indexWhere(
      (item) => item.nama == product.name,
    );

    if (index != -1) {
      // Kalau sudah ada, jumlah ditambah
      cartItems[index].jumlah += quantity;
    } else {
      // Kalau belum ada, tambahkan produk baru
      cartItems.add(
        CartItem(
          id: cartItems.length + 1,
          nama: product.name,
          harga: product.price,
          gambar: product.image,
          jumlah: quantity,
        ),
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: cardColor,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        content: Row(
          children: [
            const Icon(
              Icons.check_circle_outline,
              color: Color(0xFF72A7FF),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '$quantity x ${product.name} ditambahkan ke keranjang',
                style: const TextStyle(
                  color: textPrimary,
                ),
              ),
            ),
          ],
        ),
        action: SnackBarAction(
          label: 'LIHAT',
          textColor: const Color(0xFF72A7FF),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CartPage(),
              ),
            );
          },
        ),
      ),
    );
  }

  // =========================
  // TOMBOL BELI
  // =========================
  void beliSekarang() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: cardColor,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        content: const Text(
          'Melanjutkan ke pembelian...',
          style: TextStyle(
            color: textPrimary,
          ),
        ),
      ),
    );
  }

  // =========================
  // DETAIL PRODUK
  // =========================
  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: backgroundColor,

      // =========================
      // BOTTOM BAR
      // =========================
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(
            12,
            10,
            12,
            10,
          ),
          decoration: BoxDecoration(
            color: cardColor2,
            border: Border(
              top: BorderSide(
                color: Colors.white.withValues(alpha: 0.06),
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 12,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Untuk layar kecil
              if (constraints.maxWidth < 380) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _quantitySection(),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Expanded(
                          child: _cartButton(),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: _buyButton(),
                        ),
                      ],
                    ),
                  ],
                );
              }

              // Untuk layar normal / lebih lebar
              return Row(
                children: [
                  _quantitySection(),

                  const SizedBox(width: 10),

                  Expanded(
                    child: _cartButton(),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: _buyButton(),
                  ),
                ],
              );
            },
          ),
        ),
      ),

      // =========================
      // BODY
      // =========================
      body: CustomScrollView(
        slivers: [
          // =========================
          // IMAGE + APP BAR
          // =========================
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            elevation: 0,
            backgroundColor: backgroundColor,
            surfaceTintColor: Colors.transparent,

            leading: _circleButton(
              icon: Icons.arrow_back,
              onTap: () {
                Navigator.pop(context);
              },
            ),

            title: const Text(
              'Detail Produk',
              style: TextStyle(
                color: textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            centerTitle: true,

            actions: [
              _circleButton(
                icon: Icons.shopping_cart_outlined,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartPage(),
                    ),
                  );
                },
              ),

              const SizedBox(width: 4),

              _circleButton(
                icon: Icons.share_outlined,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Membagikan produk'),
                    ),
                  );
                },
              ),

              const SizedBox(width: 8),
            ],

            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    product.image,
                    fit: BoxFit.cover,

                    errorBuilder: (
                      context,
                      error,
                      stackTrace,
                    ) {
                      return Container(
                        color: cardColor,
                        child: const Icon(
                          Icons.image_not_supported_outlined,
                          color: Colors.grey,
                          size: 50,
                        ),
                      );
                    },
                  ),

                  // Gradient bagian atas
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.50),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.20),
                        ],
                      ),
                    ),
                  ),

                  // Label produk
                  Positioned(
                    left: 16,
                    bottom: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.verified_outlined,
                            color: Color(0xFF72A7FF),
                            size: 14,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Produk pilihan',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // =========================
          // PRODUCT INFORMATION
          // =========================
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                16,
                18,
                16,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // =========================
                  // NAMA + FAVORITE
                  // =========================
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          product.name,
                          style: const TextStyle(
                            color: textPrimary,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            height: 1.3,
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      Material(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            setState(() {
                              isFavorite = !isFavorite;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isFavorite
                                  ? Colors.redAccent
                                  : textSecondary,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // =========================
                  // HARGA
                  // =========================
                  Text(
                    formatRupiah(product.price),
                    style: const TextStyle(
                      color: textPrimary,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // =========================
                  // RATING
                  // =========================
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Colors.orange,
                          size: 20,
                        ),

                        const SizedBox(width: 5),

                        const Text(
                          '4.8',
                          style: TextStyle(
                            color: textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(width: 8),

                        Container(
                          width: 1,
                          height: 15,
                          color: Colors.white.withValues(alpha: 0.12),
                        ),

                        const SizedBox(width: 8),

                        const Text(
                          '128 ulasan',
                          style: TextStyle(
                            color: textSecondary,
                            fontSize: 12,
                          ),
                        ),

                        const Spacer(),

                        const Text(
                          '350+ terjual',
                          style: TextStyle(
                            color: textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // =========================
                  // DESKRIPSI
                  // =========================
                  _sectionTitle(
                    icon: Icons.description_outlined,
                    title: 'Deskripsi Produk',
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Produk berkualitas dengan bahan terbaik dan '
                    'desain yang nyaman digunakan. Produk ini cocok '
                    'digunakan untuk kebutuhan sehari-hari dan '
                    'memiliki kualitas yang tahan lama.',
                    style: TextStyle(
                      color: textSecondary,
                      fontSize: 14,
                      height: 1.65,
                    ),
                  ),

                  const SizedBox(height: 22),

                  // =========================
                  // VARIAN
                  // =========================
                  _sectionTitle(
                    icon: Icons.tune,
                    title: 'Pilih Varian',
                  ),

                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _variantButton('Default'),
                      _variantButton('Merah'),
                      _variantButton('Hitam'),
                      _variantButton('Putih'),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // =========================
                  // TOKO
                  // =========================
                  _sectionTitle(
                    icon: Icons.storefront_outlined,
                    title: 'Toko',
                  ),

                  const SizedBox(height: 10),

                  Container(
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.05),
                      ),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 27,
                          backgroundImage: NetworkImage(
                            'https://i.pravatar.cc/150?img=12',
                          ),
                        ),

                        const SizedBox(width: 12),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Toko Berkah Jaya',
                                style: TextStyle(
                                  color: textPrimary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),

                              SizedBox(height: 5),

                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    color: textSecondary,
                                    size: 14,
                                  ),
                                  SizedBox(width: 3),
                                  Text(
                                    'Bekasi, Jawa Barat',
                                    style: TextStyle(
                                      color: textSecondary,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF72A7FF),
                            side: const BorderSide(
                              color: Color(0xFF1455B8),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Kunjungi',
                            style: TextStyle(
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // =========================
                  // ULASAN
                  // =========================
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      _sectionTitle(
                        icon: Icons.rate_review_outlined,
                        title: 'Ulasan Pembeli',
                      ),

                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'Lihat Semua',
                          style: TextStyle(
                            color: Color(0xFF72A7FF),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  _reviewItem(
                    name: 'Ahmad',
                    rating: 5,
                    comment:
                        'Barang bagus, sesuai dengan deskripsi. '
                        'Pengiriman juga cepat.',
                  ),

                  _reviewItem(
                    name: 'Siti',
                    rating: 4,
                    comment:
                        'Kualitas produknya bagus dan packing rapi.',
                  ),

                  _reviewItem(
                    name: 'Budi',
                    rating: 5,
                    comment:
                        'Puas dengan produknya. Recommended!',
                  ),

                  const SizedBox(height: 16),

                  // =========================
                  // PRODUK MIRIP
                  // =========================
                  _sectionTitle(
                    icon: Icons.grid_view_rounded,
                    title: 'Produk Mirip',
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    height: 235,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,

                      separatorBuilder: (_, _) {
                        return const SizedBox(width: 12);
                      },

                      itemBuilder: (context, index) {
                        return _similarProductItem(
                          image: product.image,
                          name: 'Produk Mirip ${index + 1}',
                          price: 75000 + (index * 10000),
                        );
                      },
                    ),
                  ),

                  // Ruang agar tidak tertutup bottom bar
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===============================================================
  // SECTION TITLE
  // ===============================================================
  Widget _sectionTitle({
    required IconData icon,
    required String title,
  }) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,

          decoration: BoxDecoration(
            color: primaryColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(9),
          ),

          child: Icon(
            icon,
            color: const Color(0xFF72A7FF),
            size: 17,
          ),
        ),

        const SizedBox(width: 9),

        Text(
          title,
          style: const TextStyle(
            color: textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // ===============================================================
  // CIRCLE BUTTON
  // ===============================================================
  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Material(
        color: Colors.black.withValues(alpha: 0.42),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: const Padding(
            padding: EdgeInsets.all(9),
            child: Icon(
              Icons.close,
              color: Colors.transparent,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }

  // ===============================================================
  // QUANTITY SECTION
  // ===============================================================
  Widget _quantitySection() {
    return Container(
      height: 46,

      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
        ),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: quantity > 1
                ? () {
                    setState(() {
                      quantity--;
                    });
                  }
                : null,
            icon: const Icon(
              Icons.remove,
              size: 18,
            ),
            color: textPrimary,
            disabledColor: Colors.grey.shade700,
          ),

          SizedBox(
            width: 28,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),

          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: () {
              setState(() {
                quantity++;
              });
            },
            icon: const Icon(
              Icons.add,
              size: 18,
            ),
            color: textPrimary,
          ),
        ],
      ),
    );
  }

  // ===============================================================
  // CART BUTTON
  // ===============================================================
  Widget _cartButton() {
    return OutlinedButton.icon(
      onPressed: tambahKeKeranjang,

      icon: const Icon(
        Icons.shopping_cart_outlined,
        size: 19,
      ),

      label: const Text(
        'Keranjang',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),

      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF72A7FF),
        minimumSize: const Size(
          0,
          46,
        ),

        side: const BorderSide(
          color: Color(0xFF1455B8),
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(11),
        ),
      ),
    );
  }

  // ===============================================================
  // BUY BUTTON
  // ===============================================================
  Widget _buyButton() {
    return ElevatedButton(
      onPressed: beliSekarang,

      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,

        elevation: 0,

        minimumSize: const Size(
          0,
          46,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(11),
        ),
      ),

      child: const Text(
        'Beli Sekarang',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  // ===============================================================
  // VARIANT BUTTON
  // ===============================================================
  Widget _variantButton(String variant) {
    final selected = selectedVariant == variant;

    return ChoiceChip(
      label: Text(variant),

      selected: selected,

      onSelected: (_) {
        setState(() {
          selectedVariant = variant;
        });
      },

      backgroundColor: cardColor,

      selectedColor: primaryColor,

      side: BorderSide(
        color: selected
            ? primaryColor
            : Colors.white.withValues(alpha: 0.08),
      ),

      labelStyle: TextStyle(
        color: selected
            ? Colors.white
            : textSecondary,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  // ===============================================================
  // REVIEW
  // ===============================================================
  Widget _reviewItem({
    required String name,
    required int rating,
    required String comment,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,

            backgroundColor: primaryColor.withValues(alpha: 0.15),

            child: Text(
              name[0],
              style: const TextStyle(
                color: Color(0xFF72A7FF),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(
                          color: textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),

                    Row(
                      children: List.generate(
                        rating,
                        (index) {
                          return const Icon(
                            Icons.star,
                            size: 14,
                            color: Colors.orange,
                          );
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                Text(
                  comment,
                  style: const TextStyle(
                    color: textSecondary,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===============================================================
  // SIMILAR PRODUCT
  // ===============================================================
  Widget _similarProductItem({
    required String image,
    required String name,
    required int price,
  }) {
    return SizedBox(
      width: 155,

      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),

          border: Border.all(
            color: Colors.white.withValues(alpha: 0.05),
          ),
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar
              SizedBox(
                height: 140,
                width: double.infinity,

                child: Image.network(
                  image,
                  fit: BoxFit.cover,

                  errorBuilder: (
                    context,
                    error,
                    stackTrace,
                  ) {
                    return Container(
                      color: const Color(0xFF303036),

                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),

              // Info
              Padding(
                padding: const EdgeInsets.all(10),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,

                      maxLines: 1,

                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        color: textPrimary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      formatRupiah(price),

                      style: const TextStyle(
                        color: textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.orange,
                          size: 13,
                        ),

                        SizedBox(width: 3),

                        Text(
                          '4.8',
                          style: TextStyle(
                            color: textSecondary,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}