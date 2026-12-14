import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:movieza/models/movies_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteProvider with ChangeNotifier {
  final List<MovieModel> _favoriteMovie = [];
  List<MovieModel> get favoriteMovie => _favoriteMovie;

  final favsKey = "favsKey";

  bool isFavorite(MovieModel movieModel) {
    return _favoriteMovie.any((movie) => movie.id == movieModel.id);
  }

  Future<void> addOrRemoveFromFavorites(MovieModel movieModel) async {
    if (isFavorite(movieModel)) {
      _favoriteMovie.removeWhere((movie) => movie.id == movieModel.id);
    } else {
      _favoriteMovie.add(movieModel);
    }

    await saveFavorites();

    notifyListeners();
  }

  Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final stringList = _favoriteMovie
        .map((movie) => json.encode(movie.toJson()))
        .toList();

    prefs.setStringList(favsKey, stringList);
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final stringList = prefs.getStringList(favsKey) ?? [];
    _favoriteMovie.clear();
    _favoriteMovie.addAll(
      stringList.map((movie) => MovieModel.fromJson(json.decode(movie))),
    );
    notifyListeners();
  }

  void clearAllFavs() {
    _favoriteMovie.clear();
    notifyListeners();
    saveFavorites();
  }
}
