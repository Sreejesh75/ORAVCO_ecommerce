import 'package:oravco_skilltest/features/home/data/models/product_model.dart';



abstract class FavoritesEvent {}

class LoadFavorites extends FavoritesEvent {}

class ToggleFavorite extends FavoritesEvent {
  final Product product;

  ToggleFavorite(this.product);
}
