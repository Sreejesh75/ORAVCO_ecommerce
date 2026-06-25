import 'package:flutter_bloc/flutter_bloc.dart';
import 'favorites_event.dart';
import 'favorites_state.dart';
import '../../data/repositories/favorites_repository.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final FavoritesRepository repository;

  FavoritesBloc(this.repository) : super(FavoritesInitial()) {
    on<LoadFavorites>((event, emit) {
      final favorites = repository.getFavorites();
      emit(FavoritesLoaded(favorites));
    });

    on<ToggleFavorite>((event, emit) async {
      await repository.toggleFavorite(event.product);
      final favorites = repository.getFavorites();
      emit(FavoritesLoaded(favorites));
    });
  }
}
