import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:oravco_skilltest/features/home/data/models/product_model.dart';


class FavoritesRepository {
  final Box _box = Hive.box('favoritesBox');

  String get _currentUserEmail {
    final authBox = Hive.box('authBox');
    return authBox.get('email', defaultValue: 'guest') as String;
  }

  List<Product> getFavorites() {
    final email = _currentUserEmail;
    final keys = _box.keys.where((k) => k.toString().startsWith('${email}_')).toList();
    return keys.map((key) {
      final String jsonStr = _box.get(key) as String;
      final Map<String, dynamic> json = jsonDecode(jsonStr);
      return Product.fromJson(json);
    }).toList();
  }

  Future<void> toggleFavorite(Product product) async {
    final key = '${_currentUserEmail}_${product.id}';
    if (_box.containsKey(key)) {
      await _box.delete(key);
    } else {
      await _box.put(key, jsonEncode(product.toJson()));
    }
  }

  bool isFavorite(int productId) {
    return _box.containsKey('${_currentUserEmail}_$productId');
  }
}
