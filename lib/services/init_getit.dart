import 'package:get_it/get_it.dart';
import 'package:movieza/repository/movies_repo.dart';
import 'package:movieza/services/api_service.dart';
import 'package:movieza/services/navigation_service.dart';

GetIt getIt = GetIt.instance;

void setupLocator() {
  getIt.registerLazySingleton<NavigationService>(() => NavigationService());
  getIt.registerLazySingleton<ApiService>(() => ApiService());
  getIt.registerLazySingleton<MoviesRepository>(
    () => MoviesRepository(getIt<ApiService>()),
  );
}
