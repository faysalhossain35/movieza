import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movieza/app.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/view_models/favorite_provider.dart';
import 'package:movieza/view_models/movie_provider.dart';
import 'package:movieza/view_models/theme_provider.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  setupLocator();
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    // DeviceOrientation.landscapeLeft,
    // DeviceOrientation.landscapeRight,
  ]).then((_) async {
    await dotenv.load(fileName: "assets/.env");
    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<ThemeProvider>(
            create: (_) => ThemeProvider(), //..loadTheme(),
          ),
          ChangeNotifierProvider<MovieProvider>(create: (_) => MovieProvider()),
          ChangeNotifierProvider<FavoriteProvider>(
            create: (_) => FavoriteProvider(),
          ),
        ],
        child: Movieza(),
      ),
    );
  });
}
