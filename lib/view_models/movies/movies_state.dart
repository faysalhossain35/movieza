import 'package:movieza/models/movies_genres.dart';
import 'package:movieza/models/movies_model.dart';

class MoviesState {
  final int currentPage;
  final List<MovieModel> moviesList;
  final List<MoviesGenre> genresList;
  final bool isLoading;
  final String fetchError;

  MoviesState({
    this.currentPage = 1,
    this.moviesList = const [],
    this.genresList = const [],
    this.isLoading = false,
    this.fetchError = '',
  });

  MoviesState copyWith({
    int? currentPage,
    List<MovieModel>? moviesList,
    List<MoviesGenre>? genresList,
    bool? isLoading,
    String? fetchError,
  }) {
    return MoviesState(
      currentPage: currentPage ?? this.currentPage,
      moviesList: moviesList ?? this.moviesList,
      genresList: genresList ?? this.genresList,
      isLoading: isLoading ?? this.isLoading,
      fetchError: fetchError ?? this.fetchError,
    );
  }
}
