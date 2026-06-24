import 'package:flutter/material.dart';

class DetailProductPage extends StatelessWidget {
  const DetailProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Detail Produk',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.black87),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 
            Container(
              width: double.infinity,
              height: 320,
              color: Colors.grey[100],
              child: Image.asset(
                'assets/sneakers.jpeg', 
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.image_not_supported, size: 60, color: Colors.grey[400]),
                        const SizedBox(height: 8),
                        Text(
                          'Gambar tidak ditemukan',
                          style: TextStyle(color: Colors.grey[500]),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ----- Badge Toko Star Mall -----
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF3E0),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Star', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.orange)),
                            Text('Mall', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: Colors.orange)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.verified, color: Color(0xFF1E88E5), size: 16),
                      const SizedBox(width: 4),
                      const Text('Official Store', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // ----- Nama Produk -----
                  const Text(
                    'Sepatu Sneakers Pria\nSport Running Shoes Casual\nLightweight - Putih',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, height: 1.3),
                  ),
                  const SizedBox(height: 8),

                  // ----- Rating & Terjual -----
                  Row(
                    children: [
                      const Icon(Icons.star, color: Color(0xFFFFB300), size: 18),
                      const SizedBox(width: 4),
                      const Text('4.7', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(width: 4),
                      Text('(10RB Terjual)', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // ----- Harga & Diskon -----
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Rp299.000',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Rp199.000',
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFFEE4D2E)),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF0ED),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: const Color(0xFFEE4D2E).withOpacity(0.3)),
                        ),
                        child: Text(
                          '33%',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: const Color(0xFFEE4D2E)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // ----- Kelebihan Produk (Card) -----
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'KELEBIHAN PRODUK',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                        ),
                        const SizedBox(height: 10),
                        _buildKeunggulan('Ringan & Nyaman', 'dipakai seharian'),
                        const SizedBox(height: 6),
                        _buildKeunggulan('Bahan Breathable', '(Sirkulasi udara baik)'),
                        const SizedBox(height: 6),
                        _buildKeunggulan('Sol Anti-olip', 'Lebih aman'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ----- Label 3 item -----
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildLabel('100% Ori', Icons.verified_outlined),
                      _buildLabel('Gratis Ongkir', Icons.local_shipping_outlined),
                      _buildLabel('Pengembalian Mudah', Icons.autorenew_outlined),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ----- Produk Cocok Untuk Kamu -----
                  const Text(
                    'Produk Cocok Untuk Kamu',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 150,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildRecommendCard('assets/casual.jpeg', 'Rp188.000', 'Sepatu Casual'),
                        const SizedBox(width: 12),
                        _buildRecommendCard('assets/running.jpeg', 'Rp199.000', 'Running Shoes'),
                        const SizedBox(width: 12),
                        _buildRecommendCard('assets/sneakers1.jpeg', 'Rp179.000', 'Sneakers Olahraga'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),

      // ----- Bottom Navigation Bar dengan 2 tombol -----
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, -2)),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Produk ditambahkan ke keranjang')),
                    );
                  },
                  icon: const Icon(Icons.shopping_cart_outlined, size: 20),
                  label: const Text('Tambahkan ke Keranjang', style: TextStyle(fontSize: 13)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFEE4D2E),
                    side: const BorderSide(color: Color(0xFFEE4D2E)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Lanjut ke pembayaran')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFEE4D2E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                  ),
                  child: const Text('Beli Sekarang', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKeunggulan(String title, String subtitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.check_circle, color: Colors.green, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Text.rich(
            TextSpan(
              text: title,
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
              children: [
                TextSpan(text: ' $subtitle', style: const TextStyle(fontWeight: FontWeight.normal)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.grey[700]),
          const SizedBox(width: 6),
          Text(text, style: TextStyle(fontSize: 12, color: Colors.grey[800])),
        ],
      ),
    );
  }

  Widget _buildRecommendCard(String assetPath, String price, String title) {
    return Container(
      width: 130,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
            child: Image.asset(
              assetPath,
              height: 90,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 90,
                  color: Colors.grey[100],
                  child: Center(
                    child: Icon(Icons.image_not_supported, color: Colors.grey[400], size: 32),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
                const SizedBox(height: 4),
                Text(price, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFFEE4D2E))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}