import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'product_model.dart';

class ProductService {
  Future<List<ProductModel>> readApi() async {
    try {
      final url = "https://api.escuelajs.co/api/v1/products";
      http.Response res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        return compute(productModelFromJson, res.body);
      } else {
        throw Exception("Error status code: ${res.statusCode}");
      }
    } catch (e) {
      throw Exception("Error: ${e.toString()}");
    }
  }
}