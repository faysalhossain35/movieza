import 'package:material_ui/material_ui.dart';

class NavigationService {
  late GlobalKey<NavigatorState> navigatorKey;
  NavigationService() {
    navigatorKey = GlobalKey<NavigatorState>();
  }

  Future<dynamic>? navigate(Widget widget) {
    return navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (context) => widget),
    );
  }

  Future<dynamic>? navigateReplace(Widget widget) {
    return navigatorKey.currentState?.pushReplacement(
      MaterialPageRoute(builder: (context) => widget),
    );
  }

  Future<void> showDialog(BuildContext? context, widget) async {
    await showAdaptiveDialog(
      context: context ?? navigatorKey.currentContext!,
      builder: (context) => widget,
    );
  }

  void showSnackbar(String message) {
    final context = navigatorKey.currentContext!;
    ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
    final snackbarWidget = SnackBar(
      duration: Duration(seconds: 1),
      content: Text(message, style: TextStyle(color: Colors.white)),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackbarWidget);
  }
}
