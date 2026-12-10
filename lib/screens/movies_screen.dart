import 'package:material_ui/material_ui.dart';
import 'package:movieza/contants/app_icons.dart';
import 'package:movieza/models/movies_genres.dart';
import 'package:movieza/models/movies_model.dart';
import 'package:movieza/repository/movies_repo.dart';
import 'package:movieza/screens/favorites_screen.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/services/navigation_service.dart';
import 'package:movieza/widgets/movies/movies_widget.dart';

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Popular Movies"),
        actions: [
          IconButton(
            onPressed: () {
              // getIt<NavigationService>().showSnackbar();
              // getIt<NavigationService>().showDialog(MoviesWidget());
              getIt<NavigationService>().navigate(const FavoritesScreen());
            },
            icon: const Icon(AppIcons.favoriteRounded, color: Colors.red),
          ),
          IconButton(
            onPressed: () async {
              // final List<MovieModel> movies = await getIt<ApiService>().fetchMovies();
              // log("movies $movies");
              // final List<MoviesGenre> genres =
              //     await getIt<MoviesRepository>().fetchGenres();
              // await getIt<ApiService>().fetchGenres();

              // log("Genres are $genres");
            },
            icon: const Icon(AppIcons.darkMode),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return MoviesWidget();
        },
      ),
    );
  }
}
