import 'package:movieza/models/movies_genres.dart';
import 'package:movieza/models/movies_model.dart';
import 'package:movieza/repository/movies_repo.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/view_models/movie_provider.dart';
import 'package:provider/provider.dart';

class GenreUtils {
  static List<MoviesGenre> moviesGenresNames(List<int> genreIds, context) {
    final movieModelProvider = Provider.of<MovieProvider>(context);
    final moviesRepository = getIt<MoviesRepository>();
    final cachedGeneres = movieModelProvider.genresList;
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
