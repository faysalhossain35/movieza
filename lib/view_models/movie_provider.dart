import 'package:material_ui/material_ui.dart';
import 'package:movieza/models/movies_genres.dart';
import 'package:movieza/models/movies_model.dart';
import 'package:movieza/repository/movies_repo.dart';
import 'package:movieza/services/init_getit.dart';

class MovieProvider with ChangeNotifier {
  final List<MovieModel> _movieList = [];
  List<MovieModel> get movieList => _movieList;

  List<MoviesGenre> _genresList = [];
  List<MoviesGenre> get genresList => _genresList;

  int currentPage = 1;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _fetchMoviesError = '';
  String get fetchMoviesError => _fetchMoviesError;

  final MoviesRepository _moviesRepository = getIt<MoviesRepository>();

  Future<void> getMovies() async {
    _isLoading = false;
    notifyListeners();

    try {
      if (_genresList.isEmpty) {
        _genresList = await _moviesRepository.fetchGenres();
      }
      List<MovieModel> movies = await _moviesRepository.fetchMovies(
        page: currentPage,
      );
      _movieList.addAll(movies);
      currentPage++;
      _fetchMoviesError = "";
    } catch (error) {
      debugPrint("An Error Ocured: $error");
      _fetchMoviesError = error.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
