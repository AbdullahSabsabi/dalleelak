import 'package:daleelak/features/favourite/data/repo/favorite_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FavoriteRemoteDataSource {
  final SupabaseClient supabase;

  FavoriteRemoteDataSource(this.supabase);

  String get userId => supabase.auth.currentUser!.id;

  Future<void> addToFavorites(String placeId) async {
    await supabase.from('favorites').insert({
      'user_id': userId,
      'place_id': placeId,
    });
  }

  Future<void> removeFromFavorites(String placeId) async {
    await supabase
        .from('favorites')
        .delete()
        .eq('user_id', userId)
        .eq('place_id', placeId);
  }

  Future<List<String>> getUserFavorites() async {
    final response = await supabase
        .from('favorites')
        .select('place_id')
        .eq('user_id', userId);

    final data = List<Map<String, dynamic>>.from(response);

    return data.map((e) => e['place_id'] as String).toList();
  }

  Future<bool> isFavorite(String placeId) async {
    final response = await supabase
        .from('favorites')
        .select()
        .eq('user_id', userId)
        .eq('place_id', placeId)
        .maybeSingle();

    return response != null;
  }
}

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteRemoteDataSource remote;

  FavoriteRepositoryImpl(this.remote);

  @override
  Future<void> addToFavorites(String placeId) {
    return remote.addToFavorites(placeId);
  }

  @override
  Future<void> removeFromFavorites(String placeId) {
    return remote.removeFromFavorites(placeId);
  }

  @override
  Future<List<String>> getUserFavorites() {
    return remote.getUserFavorites();
  }

  @override
  Future<bool> isFavorite(String placeId) {
    return remote.isFavorite(placeId);
  }
}
