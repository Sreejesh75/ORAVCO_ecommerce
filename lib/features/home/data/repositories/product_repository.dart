import 'package:dio/dio.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_client.dart';
import '../models/product_model.dart';

class ProductRepository {
  final DioClient _dioClient;

  ProductRepository({DioClient? dioClient}) : _dioClient = dioClient ?? DioClient();

  Future<List<Product>> getProducts() async {
    try {
      final response = await _dioClient.dio.get(ApiEndpoints.products);
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products. Status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('DioException fetching products: ${e.message}');
    } catch (e) {
      throw Exception('Error fetching products: $e');
    }
  }
}
