import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:movieza/contants/app_icons.dart';
import 'package:movieza/contants/app_theme.dart';
import 'package:movieza/screens/favorites_screen.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/services/navigation_service.dart';
import 'package:movieza/view_models/movie_provider.dart';
import 'package:movieza/view_models/theme_provider.dart';
import 'package:movieza/widgets/movies/movies_widget.dart';
import 'package:provider/provider.dart';

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //final themeProvider = Provider.of<ThemeProvider>(context);

    debugPrint("Build1");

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
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              debugPrint("Build2");
              return IconButton(
                onPressed: () async {
                  // final List<MovieModel> movies = await getIt<ApiService>().fetchMovies();
                  // log("movies $movies");
                  // final List<MoviesGenre> genres =
                  //     await getIt<MoviesRepository>().fetchGenres();
                  // await getIt<ApiService>().fetchGenres();

                  // log("Genres are $genres");

                  themeProvider.toggleTheme();
                },
                icon: Icon(
                  themeProvider.themeMode == AppTheme.darkTheme
                      ? AppIcons.lightMode
                      : AppIcons.darkMode,
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer(
        builder: (context, MovieProvider movieProvider, child) {
          if (movieProvider.isLoading && movieProvider.movieList.isEmpty) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (movieProvider.fetchMoviesError.isNotEmpty) {
            return Center(child: Text(movieProvider.fetchMoviesError));
          }

          return NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification scrollInfo) {
              if (scrollInfo.metrics.pixels ==
                      scrollInfo.metrics.maxScrollExtent &&
                  !movieProvider.isLoading) {
                movieProvider.getMovies();

                return true;
              }
              return false;
            },
            child: ListView.builder(
              itemCount: movieProvider.movieList.length,
              itemBuilder: (context, index) {
                return ChangeNotifierProvider.value(
                  value: movieProvider.movieList[index],
                  child: MoviesWidget(),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
