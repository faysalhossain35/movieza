import 'package:material_ui/material_ui.dart';
import 'package:movieza/models/movies_genres.dart';
import 'package:movieza/models/movies_model.dart';
import 'package:movieza/utils/genre_utils.dart';

class GenresWidget extends StatelessWidget {
  const GenresWidget({super.key, required this.movieModel});

  final MovieModel movieModel;

  @override
  Widget build(BuildContext context) {
    List<MoviesGenre> movieGenre = GenreUtils.moviesGenresNames(
      movieModel.genreIds,
    );
    return Wrap(
      children: List.generate(
        movieGenre.length,
        (index) =>
            chipWidget(genreName: movieGenre[index].name, context: context),
      ),
    );
  }

  Widget chipWidget({
    required String genreName,
    required BuildContext context,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.2),
          border: Border.all(color: Theme.of(context).colorScheme.surface),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Text(
            genreName,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
