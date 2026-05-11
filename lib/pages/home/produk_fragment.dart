import 'package:flutter/material.dart';
import '../../models/produk.dart';
import '../../services/api_service.dart';
import '../../widgets/produk_card.dart';

class ProdukFragment extends StatefulWidget {
  @override
  _ProdukFragmentState createState() =>
      _ProdukFragmentState();
}

class _ProdukFragmentState extends State<ProdukFragment> {

  bool isGrid = true;

  late Future<List<Produk>> futureProduk;

  @override
  void initState() {
    super.initState();

    futureProduk = ApiService.getProduk();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFF5F5F5),

      body: Stack(
        children: [

          FutureBuilder<List<Produk>>(

            future: futureProduk,

            builder: (context, snapshot) {

              // Loading
              if (snapshot.connectionState ==
                  ConnectionState.waiting) {

                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              // Error
              if (snapshot.hasError) {

                return const Center(
                  child: Text(
                    "Terjadi Error",
                    style: TextStyle(fontSize: 18),
                  ),
                );
              }

              // Data kosong
              if (!snapshot.hasData ||
                  snapshot.data!.isEmpty) {

                return const Center(
                  child: Text(
                    "Data Produk Kosong",
                  ),
                );
              }

              final list = snapshot.data!;

              return isGrid
                  ? buildGrid(list)
                  : buildList(list);
            },
          ),

          // Tombol Toggle Grid/List
          Positioned(
            bottom: 20,
            right: 20,

            child: FloatingActionButton(

              backgroundColor: Colors.black,

              onPressed: () {

                setState(() {
                  isGrid = !isGrid;
                });
              },

              child: Icon(

                isGrid
                    ? Icons.view_list_rounded
                    : Icons.grid_view_rounded,

                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // GRID MODE
  Widget buildGrid(List<Produk> list) {

    return GridView.builder(

      padding: const EdgeInsets.all(12),

      itemCount: list.length,

      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount: 2,
        childAspectRatio: 0.68,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
      ),

      itemBuilder: (context, index) {

        return ProdukCard(
          produk: list[index],
        );
      },
    );
  }

  // LIST MODE
  Widget buildList(List<Produk> list) {

    return ListView.builder(

      padding: const EdgeInsets.all(12),

      itemCount: list.length,

      itemBuilder: (context, index) {

        return Padding(

          padding:
              const EdgeInsets.only(bottom: 14),

          child: SizedBox(

            height: 320,

            child: ProdukCard(
              produk: list[index],
            ),
          ),
        );
      },
    );
  }
}