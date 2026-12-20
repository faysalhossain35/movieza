import 'dart:convert';

import 'package:flutter_riverpod/legacy.dart';
import 'package:movieza/models/movies_model.dart';
import 'package:movieza/view_models/favorites/favorites_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

final favoritesProvider =
    StateNotifierProvider<FavoritesProvider, FavoritesState>(
      (_) => FavoritesProvider(),
    );

class FavoritesProvider extends StateNotifier<FavoritesState> {
  FavoritesProvider() : super(FavoritesState());

  final favsKey = 'favsKey';

  bool isFavorite(MovieModel movieModel) {
    return state.favoritesList.any((movie) => movie.id == movieModel.id);
  }

  Future<void> addorRemove(MovieModel movieModel) async {
    bool wasFavorite = isFavorite(movieModel);

    List<MovieModel> updatedFavoriteList = wasFavorite
        ? state.favoritesList
              .where((element) => element.id != movieModel.id)
              .toList()
        : [...state.favoritesList, movieModel];

    state = state.copyWith(favoritesList: updatedFavoriteList);
    await saveFavorites();
  }

  Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final stringList = state.favoritesList
        .map((movie) => json.encode(movie.toJson()))
        .toList();

    await prefs.setStringList(favsKey, stringList);
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final stringList = prefs.getStringList(favsKey) ?? [];

    final movies = stringList
        .map((movie) => MovieModel.fromJson(json.decode(movie)))
        .toList();

    state = state.copyWith(favoritesList: movies);
  }

  Future<void> clearAllFavs() async {
    state = state.copyWith(favoritesList: []);
    await saveFavorites();
  }
}
