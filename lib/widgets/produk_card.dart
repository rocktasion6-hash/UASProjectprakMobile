import 'package:flutter/material.dart';
import '../models/produk.dart';

class ProdukCard extends StatelessWidget {

  final Produk produk;

  const ProdukCard({
    super.key,
    required this.produk,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Expanded(

            child: Container(

              width: double.infinity,

              padding: const EdgeInsets.all(16),

              decoration: const BoxDecoration(

                color: Color(0xFFF7F7F7),

                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(22),
                  topRight: Radius.circular(22),
                ),
              ),

              child: Image.network(
                produk.image,
                fit: BoxFit.contain,
              ),
            ),
          ),

          Padding(

            padding: const EdgeInsets.all(12),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(

                  produk.title,

                  maxLines: 2,

                  overflow:
                      TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 10),

                Text(

                  "Rp ${produk.price}",

                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Container(

                  width: double.infinity,

                  padding:
                      const EdgeInsets.symmetric(
                    vertical: 10,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius:
                        BorderRadius.circular(12),
                  ),

                  child: const Center(

                    child: Text(

                      "Beli Sekarang",

                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}