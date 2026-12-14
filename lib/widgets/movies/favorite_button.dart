import 'package:material_ui/material_ui.dart';
import 'package:movieza/contants/app_icons.dart';
import 'package:movieza/models/movies_model.dart';
import 'package:movieza/view_models/favorite_provider.dart';
import 'package:provider/provider.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.movieModel});
  final MovieModel movieModel;

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, FavoriteProvider favoriteProvider, _) {
        return IconButton(
          onPressed: () {
            favoriteProvider.addOrRemoveFromFavorites(movieModel);
          },
          icon: Icon(
            favoriteProvider.isFavorite(movieModel)
                ? AppIcons.favoriteRounded
                : AppIcons.favoriteOutLineRounded,
            color: favoriteProvider.isFavorite(movieModel)
                ? Colors.red
                : null, // isFavorite ? Colors.red : null,
            size: 20,
          ),
        );
      },
    );
  }
}
