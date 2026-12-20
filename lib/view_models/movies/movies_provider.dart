import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:movieza/models/movies_model.dart';
import 'package:movieza/repository/movies_repo.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/view_models/movies/movies_state.dart';

final moviesProvider = StateNotifierProvider<MoviesProvider, MoviesState>(
  (_) => MoviesProvider(),
);

final currentMovies = Provider.family<MovieModel, int>((ref, index) {
  return ref.watch(moviesProvider).moviesList[index];
});

class MoviesProvider extends StateNotifier<MoviesState> {
  MoviesProvider() : super(MoviesState());

  final MoviesRepository _moviesRepository = getIt<MoviesRepository>();

  Future<void> getMovies() async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true);
    try {
      if (state.genresList.isEmpty) {
        final genresList = await _moviesRepository.fetchGenres();
        state = state.copyWith(genresList: genresList);
      }
      List<MovieModel> movies = await _moviesRepository.fetchMovies(
        page: state.currentPage,
      );

      state = state.copyWith(
        moviesList: [...state.moviesList, ...movies],
        currentPage: state.currentPage + 1,
        fetchError: '',
        isLoading: false,
      );
    } catch (error) {
      state = state.copyWith(fetchError: error.toString(), isLoading: false);
      rethrow;
    }
  }
}
