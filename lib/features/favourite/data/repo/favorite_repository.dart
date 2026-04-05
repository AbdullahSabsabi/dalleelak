abstract class FavoriteRepository {
  Future<void> addToFavorites(String placeId);
  Future<void> removeFromFavorites(String placeId);
  Future<List<String>> getUserFavorites();
  Future<bool> isFavorite(String placeId);
}
