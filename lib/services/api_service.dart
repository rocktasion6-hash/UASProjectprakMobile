import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/produk.dart';

class ApiService {

  static Future<List<Produk>> getProduk() async {

    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data.map((json) =>
          Produk.fromJson(json)).toList();

    } else {
      throw Exception('Gagal mengambil data');
    }
  }
}