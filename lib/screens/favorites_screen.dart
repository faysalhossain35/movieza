import 'package:material_ui/material_ui.dart';
import 'package:movieza/contants/app_icons.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favorites Movies"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(AppIcons.delete, color: Colors.red),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Favorite Movie $index"),
          );
        },
      ),
    );
  }
}
