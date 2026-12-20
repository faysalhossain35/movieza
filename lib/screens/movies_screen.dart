import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movieza/constants/app_icons.dart';
import 'package:movieza/enums/theme_enums.dart';
import 'package:movieza/screens/favorites_screen.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/services/navigation_service.dart';
import 'package:movieza/view_models/movies/movies_provider.dart';
import 'package:movieza/view_models/theme_provider.dart';
import 'package:movieza/widgets/movies/movies_widget.dart';

class MoviesScreen extends ConsumerWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Popular Movies"),
        actions: [
          IconButton(
            onPressed: () {
              getIt<NavigationService>().navigate(const FavoritesScreen());
            },
            icon: const Icon(AppIcons.favoriteRounded, color: Colors.red),
          ),
          Consumer(
            builder: (context, ref, child) {
              final themeState = ref.watch(themeProvider);
              return IconButton(
                onPressed: () async {
                  ref.read(themeProvider.notifier).toggleTheme();
                },
                icon: Icon(
                  themeState == ThemeEnums.light
                      ? AppIcons.darkMode
                      : AppIcons.lightMode,
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer(
        builder: (context, WidgetRef ref, child) {
          final movieState = ref.watch(moviesProvider);

          if (movieState.isLoading && movieState.moviesList.isEmpty) {
            return const Center(child: CircularProgressIndicator.adaptive());
          } else if (movieState.fetchError.isNotEmpty) {
            return Center(child: Text(movieState.fetchError));
          }
          return NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification scrollInfo) {
              if (scrollInfo.metrics.pixels ==
                      scrollInfo.metrics.maxScrollExtent &&
                  !movieState.isLoading) {
                ref.read(moviesProvider.notifier).getMovies();
                return true;
              }

              return false;
            },
            child: ListView.builder(
              itemCount: movieState.moviesList.length,
              itemBuilder: (context, index) {
                return MoviesWidget(movieModel: movieState.moviesList[index]);
              },
            ),
          );
        },
      ),
    );
  }
}
