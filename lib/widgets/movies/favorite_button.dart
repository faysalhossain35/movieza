import 'package:material_ui/material_ui.dart';
import 'package:movieza/contants/app_icons.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/services/navigation_service.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        // TODO: Implement the favorite logic
      },
      icon: Icon(
        AppIcons.favoriteOutLineRounded,
        color: null, // isFavorite ? Colors.red : null,
        size: 20,
      ),
    );
  }
}
