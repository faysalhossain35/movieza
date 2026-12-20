import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movieza/screens/movies_screen.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/services/navigation_service.dart';
import 'package:movieza/view_models/favorites/favorites_provider.dart';
import 'package:movieza/view_models/movies/movies_provider.dart';
import 'package:movieza/widgets/app_error_widget.dart';

final intializationProvider = FutureProvider.autoDispose<void>((ref) async {
  ref.keepAlive();

  await Future.microtask(() async {
    await ref.read(favoritesProvider.notifier).loadFavorites();
    await ref.read(moviesProvider.notifier).getMovies();
  });
});

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final initWatch = ref.watch(intializationProvider);
    return Scaffold(
      body: initWatch.when(
        data: (_) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            getIt<NavigationService>().navigateReplace(const MoviesScreen());
          });

          return const SizedBox.shrink();
        },
        error: (error, _) {
          return AppErrorWidget(
            errorText: error.toString(),
            retryFunction: () => ref.refresh(intializationProvider),
          );
        },
        loading: () {
          return Center(child: const CircularProgressIndicator.adaptive());
        },
      ),
    );
  }
}
