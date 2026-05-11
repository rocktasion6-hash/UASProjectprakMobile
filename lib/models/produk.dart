class Produk {

  final String title;
  final double price;
  final String image; 

  Produk({
    required this.title,
    required this.price,
    required this.image,
  });

  factory Produk.fromJson(Map<String, dynamic> json) {

    return Produk(
      title: json['title'],
      price: json['price'].toDouble(),
      image: json['image'],
    );
  }
}