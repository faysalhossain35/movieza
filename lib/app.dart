import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movieza/enums/theme_enums.dart';
import 'package:movieza/screens/splash_screen.dart';
import 'package:movieza/services/init_getit.dart';
import 'package:movieza/services/navigation_service.dart';
import 'package:movieza/view_models/theme_provider.dart';

class Movieza extends ConsumerWidget {
  const Movieza({super.key});

  //final navigationKey = NavigationService().navigatorKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeProvider);
    return MaterialApp(
      navigatorKey: getIt<NavigationService>().navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'Movieza',
      theme: themeState == ThemeEnums.dark
          ? ThemeData.dark()
          : ThemeData.light(),
      home: const SplashScreen(),
    );
  }
}
