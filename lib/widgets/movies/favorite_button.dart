import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movieza/constants/app_icons.dart';
import 'package:movieza/models/movies_model.dart';
import 'package:movieza/view_models/favorites/favorites_provider.dart';

class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({super.key, required this.movieModel});

  final MovieModel movieModel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesList = ref.watch(
      favoritesProvider.select((state) => state.favoritesList),
    );
    final isFavorite = favoritesList.any((movie) => movie.id == movieModel.id);
    return IconButton(
      onPressed: () {
        ref.read(favoritesProvider.notifier).addorRemove(movieModel);
      },
      icon: Icon( isFavorite?
        AppIcons.favoriteRounded:  AppIcons.favoriteOutLineRounded,
        color: isFavorite ? Colors.red : null, 
        size: 20,
      ),
    );
  }
}
