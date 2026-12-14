import 'package:material_ui/material_ui.dart';
import 'package:movieza/constants/app_theme.dart';
import 'package:movieza/screens/movies_screen.dart';
import 'package:movieza/screens/splash_screen.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/services/navigation_service.dart';
import 'package:movieza/view_models/theme_provider.dart';
import 'package:provider/provider.dart';

class Movieza extends StatelessWidget {
  const Movieza({super.key});

  //final navigationKey = NavigationService().navigatorKey;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      navigatorKey: getIt<NavigationService>().navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'Movieza',
      theme: themeProvider.themeMode,
      home: const SplashScreen(), //MoviesScreen(),
    );
  }
}
