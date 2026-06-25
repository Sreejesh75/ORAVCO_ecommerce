import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:oravco_skilltest/features/home/data/models/product_model.dart';


class FavoritesRepository {
  final Box _box = Hive.box('favoritesBox');

  List<Product> getFavorites() {
    final List<dynamic> data = _box.values.toList();
    return data.map((e) {
      final Map<String, dynamic> json = jsonDecode(e as String);
      return Product.fromJson(json);
    }).toList();
  }

  Future<void> toggleFavorite(Product product) async {
    final key = product.id.toString();
    if (_box.containsKey(key)) {
      await _box.delete(key);
    } else {
      await _box.put(key, jsonEncode(product.toJson()));
    }
  }

  bool isFavorite(int productId) {
    return _box.containsKey(productId.toString());
  }
}
