import 'package:material_ui/material_ui.dart';
import 'package:movieza/contants/app_icons.dart';
import 'package:movieza/models/movies_genres.dart';
import 'package:movieza/models/movies_model.dart';
import 'package:movieza/repository/movies_repo.dart';
import 'package:movieza/screens/favorites_screen.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/services/navigation_service.dart';
import 'package:movieza/widgets/movies/movies_widget.dart';

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  final List<MovieModel> _movies = [];
  int _currentPage = 1;
  bool _isLoading = false;
  final ScrollController _scrollController = ScrollController();

  @override
  initState() {
    super.initState();
    _loadMoreMovies();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
            _scrollController.position.maxScrollExtent &&
        !_isLoading) {
      // Load more movies when reaching the bottom of the list
      _loadMoreMovies();
    }
  }

  Future<void> _loadMoreMovies() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final List<MovieModel> newMovies = await getIt<MoviesRepository>()
          .fetchMovies(page: _currentPage);
      setState(() {
        _movies.addAll(newMovies);
        _currentPage++;
      });
    } catch (error) {
      debugPrint("Error loading movies: $error");
      getIt<NavigationService>().showSnackbar("Error loading movies: $error");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Populer Movies"),
        actions: [
          IconButton(
            onPressed: () {
              getIt<NavigationService>().navigate(FavoritesScreen());
            },
            icon: Icon(AppIcons.favoriteRounded, color: Colors.red),
          ),
          IconButton(
            onPressed: () async {
              // final List<MovieModel> movies = await getIt<ApiService>()
              //     .fetchMovies();
              // debugPrint("Movies: $movies");
              final List<MoviesGenre> genres = await getIt<MoviesRepository>()
                  .fetchGenres();

              // await getIt<ApiService>()
              //     .fetchGenres();

              debugPrint("Genres: $genres");
            },
            icon: Icon(AppIcons.darkMode),
          ),
        ],
      ),
      body: _isLoading && _movies.isEmpty
          ? const Center(child: CircularProgressIndicator.adaptive())
          : ListView.builder(
              controller: _scrollController,
              itemCount:
                  _movies.length +
                  (_isLoading
                      ? 1
                      : 0), // Add an extra item for the loading indicator
              itemBuilder: (context, index) {
                if (index < _movies.length) {
                  return MoviesWidget(movieModel: _movies[index]);
                }
                return null;
              },
            ),
    );
  }
}
