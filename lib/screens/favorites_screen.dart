import 'package:material_ui/material_ui.dart';
import 'package:movieza/constants/app_icons.dart';
import 'package:movieza/view_models/favorite_provider.dart';
import 'package:movieza/widgets/movies/movies_widget.dart';
import 'package:provider/provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Movies"),
        actions: [
          IconButton(
            onPressed: () {
              favoriteProvider.clearAllFavs();
            },
            icon: const Icon(AppIcons.delete, color: Colors.red),
          ),
        ],
      ),
      body: favoriteProvider.favoriteMovie.isEmpty
          ? Center(
              child: Text("No Added Favorites", style: TextStyle(fontSize: 20)),
            )
          : ListView.builder(
              itemCount: favoriteProvider.favoriteMovie.length,
              itemBuilder: (context, index) {
                return ChangeNotifierProvider.value(
                  value: favoriteProvider.favoriteMovie[index],
                  child: const MoviesWidget(),
                ); //const Text("data");
              },
            ),
    );
  }
}
