import 'package:oravco_skilltest/features/home/data/models/product_model.dart';


abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<Product> favorites;

  FavoritesLoaded(this.favorites);
}
