import 'package:movieza/models/movies_genres.dart';
import 'package:movieza/repository/movies_repo.dart';
import 'package:movieza/services/init_getit.dart';

class GenreUtils {
  static List<MoviesGenre> moviesGenresNames(List<int> genreIds) {
    final moviesRepository = getIt<MoviesRepository>();
    final cachedGeneres = [];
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
