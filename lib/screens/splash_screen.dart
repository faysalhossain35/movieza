import 'package:material_ui/material_ui.dart';
import 'package:movieza/repository/movies_repo.dart';
import 'package:movieza/screens/movies_screen.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/services/navigation_service.dart';
import 'package:movieza/view_models/favorite_provider.dart';
import 'package:movieza/view_models/movie_provider.dart';
import 'package:movieza/widgets/app_error_widget.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  Future<void> _loadData(BuildContext context) async {
    await Future.microtask(() async {
      if (!context.mounted) return;
      await Provider.of<FavoriteProvider>(
        context,
        listen: false,
      ).loadFavorites();
      if (!context.mounted) return;
      await Provider.of<MovieProvider>(context, listen: false).getMovies();
    });

    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //   Provider.of<MovieProvider>(context, listen: false).getMovies();
    // });
  }

  // @override
  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MovieProvider>(context, listen: false);

    return Scaffold(
      body: FutureBuilder(
        future: _loadData(context),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator.adaptive());
          } else if (snapshot.hasError) {
            if (moviesProvider.genresList.isNotEmpty) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                getIt<NavigationService>().navigateReplace(MoviesScreen());
              });
            }
            return Provider.of<MovieProvider>(context).isLoading
                ? const Center(child: CircularProgressIndicator.adaptive())
                : AppErrorWidget(
                    errorText: snapshot.error.toString(),
                    retryFunction: () async {
                      await _loadData(context);
                    },
                  );
          } else {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              getIt<NavigationService>().navigateReplace(MoviesScreen());
            });

            return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
