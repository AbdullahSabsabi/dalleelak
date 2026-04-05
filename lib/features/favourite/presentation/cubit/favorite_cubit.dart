import 'package:daleelak/features/favourite/data/repo/favorite_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final FavoriteRepository repo;

  List<String> _favorites = [];

  FavoriteCubit(this.repo) : super(FavoriteInitial());

  Future<void> loadFavorites() async {
    emit(FavoriteLoading());
    try {
      _favorites = await repo.getUserFavorites();
      emit(FavoriteLoaded(_favorites));
    } catch (e) {
      emit(FavoriteError("فشل تحميل المفضلة"));
    }
  }

  Future<void> toggleFavorite(String placeId) async {
    try {
      if (_favorites.contains(placeId)) {
        await repo.removeFromFavorites(placeId);
        _favorites.remove(placeId);
      } else {
        await repo.addToFavorites(placeId);
        _favorites.add(placeId);
      }

      emit(FavoriteLoaded(List.from(_favorites)));
    } catch (e) {
      emit(FavoriteError("خطأ في تحديث المفضلة"));
    }
  }

  bool isFavorite(String placeId) {
    return _favorites.contains(placeId);
  }
}
