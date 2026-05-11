import 'package:flutter/material.dart';

import '../../models/produk.dart';
import '../../services/api_service.dart';

import '../../widgets/banner_slider.dart';
import '../../widgets/produk_card.dart';

class HomeFragment extends StatelessWidget {
  HomeFragment({super.key});

  // 🔷 Banner List
  final List<String> bannerList = [
    "assets/images/banner1.jpeg",
    "assets/images/banner2.jpeg",
    "assets/images/banner3.jpeg",
  ];

  @override
  Widget build(BuildContext context) {
    // 🔷 LOGIKA RESPONSIF VIKS:
    // Mengambil lebar layar perangkat
    double screenWidth = MediaQuery.of(context).size.width;
    
    // Jika lebar layar di bawah 600 (standar HP), maka 2 kolom.
    // Jika di atas 600 (Tablet/Layar Lebar), maka 3 kolom.
    int crossAxisCount = screenWidth < 600 ? 2 : 3;

    return FutureBuilder<List<Produk>>(
      future: ApiService.getProduk(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Center(child: Text("Terjadi Error"));
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("Tidak ada data produk"));
        }

        final produkList = snapshot.data!;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔷 BANNER
              SizedBox(
                width: double.infinity,
                child: AspectRatio(
                  aspectRatio: 16 / 7, 
                  child: BannerSlider(images: bannerList),
                ),
              ),

              const SizedBox(height: 20),

              // 🔷 TITLE
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Produk Populer:",
                  style: TextStyle(
                    fontSize: 22, 
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // 🔷 GRID PRODUK RESPONSIF
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(15), 
                itemCount: produkList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount, // 2 untuk HP, 3 untuk Tablet
                  
                  // 🔷 childAspectRatio harus di bawah 1.0 agar kartu memanjang ke bawah.
                  // 0.7 adalah angka ideal untuk foto + teks nama & harga.
                  childAspectRatio: 0.7, 
                  
                  crossAxisSpacing: 20, // Jarak antar kartu ke samping
                  mainAxisSpacing: 20,  // Jarak antar kartu ke bawah
                ),
                itemBuilder: (context, index) {
                  final Produk produk = produkList[index];
                  return ProdukCard(produk: produk);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}