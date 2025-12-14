// lib/features/bai10_fakestore_products/data/api.dart
import 'package:dio/dio.dart';
import 'product.dart'; // cùng folder data
// (tuỳ IDE, có thể bỏ dòng này nếu báo thừa)

class API {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://fakestoreapi.com'));

  Future<List<Product>> getAllProducts() async {
    try {
      final response = await _dio.get('/products');

      if (response.statusCode == 200) {
        final data = response.data as List;
        final listProduct = data.map((json) => Product.fromJson(json)).toList();
        print('Lấy data thành công: ${listProduct.length} sản phẩm');
        return listProduct;
      } else {
        throw Exception('Lỗi API: ${response.statusCode}');
      }
    } catch (e) {
      print('Lỗi API: $e');
      rethrow;
    }
  }

  // Nếu muốn giữ tên cũ
  Future<List<Product>> getAllProduct() {
    return getAllProducts();
  }
}
