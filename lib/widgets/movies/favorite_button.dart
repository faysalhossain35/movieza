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
        getIt<NavigationService>().showSnackbar("Movie is added to Favorite");
      },
      icon: Icon(AppIcons.favoriteOutLineRounded, size: 20),
    );
  }
}
