import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movieza/models/movies_genres.dart';
import 'package:movieza/view_models/movies/movies_provider.dart';

class GenreUtils {
  static List<MoviesGenre> moviesGenresNames(
    List<int> genreIds,
    WidgetRef ref,
  ) {
    //final moviesRepository = getIt<MoviesRepository>();
    final moviesGenres = ref.watch(moviesProvider);
    final cachedGeneres = moviesGenres.genresList;
    List<MoviesGenre> genresName = [];
    for (var genreId in genreIds) {
      var genre = cachedGeneres.firstWhere(
        (g) => g.id == genreId,
        orElse: () => MoviesGenre(id: 9999, name: 'Unknown'),
      );
      genresName.add(genre);
    }

    return genresName;
  }
}
