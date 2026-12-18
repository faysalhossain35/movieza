import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:movieza/constants/api_constants.dart';
import 'package:movieza/models/movies_genres.dart';
import 'package:movieza/models/movies_model.dart';

class ApiService {
  Future<List<MovieModel>> fetchMovies({int page = 1}) async {
    final queryParameters = {'page': page.toString()};
    if (ApiConstants.bearerToken.trim().isEmpty) {
      final apiKey = ApiConstants.apiKey.trim();
      if (apiKey.isEmpty) {
        throw StateError(
          'Set MOVIES_BEARERTOKEN or MOVIES_API_KEY in assets/.env.',
        );
      }
      queryParameters['api_key'] = apiKey;
    }

    final url = Uri.parse(
      '${ApiConstants.apiBaseUrl}/movie/popular?language=en-US&page=$page',
    ).replace(queryParameters: queryParameters);
    final response = await http
        .get(url, headers: ApiConstants.header)
        .timeout(Duration(seconds: 10));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      //log("Data:---- $data");
      return List.from(
        data['results'].map((movie) => MovieModel.fromJson(movie)),
      );
    } else {
      throw Exception("Failed to load Movies: ${response.statusCode}");
    }
  }

  Future<List<MoviesGenre>> fetchGenres() async {
    final Map<String, String> queryParameters = {};
    if (ApiConstants.bearerToken.trim().isEmpty) {
      final apiKey = ApiConstants.apiKey.trim();
      if (apiKey.isEmpty) {
        throw StateError(
          'Set MOVIES_BEARERTOKEN or MOVIES_API_KEY in assets/.env.',
        );
      }
      queryParameters['api_key'] = apiKey;
    }

    final url = Uri.parse(
      '${ApiConstants.apiBaseUrl}/genre/movie/list?language=en',
    ).replace(queryParameters: queryParameters);
    final response = await http
        .get(url, headers: ApiConstants.header)
        .timeout(Duration(seconds: 10));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      //log("Data:---- $data");
      return List.from(
        data['genres'].map((movie) => MoviesGenre.fromJson(movie)),
      );
    } else {
      throw Exception("Failed to load Genres: ${response.statusCode}");
    }
  }

  // Future<List<MoviesGenre>> fetchGenres() async {
  //   final url = Uri.parse(
  //     "${ApiConstants.baseUrl}/genre/movie/list?language=en",
  //   );
  //   final response = await http
  //       .get(url, headers: ApiConstants.header)
  //       .timeout(const Duration(seconds: 10));
  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     // log("data $data");
  //     return List.from(
  //       data['genres'].map((element) => MoviesGenre.fromJson(element)),
  //     );
  //   } else {
  //     throw Exception("Failed to load movies: ${response.statusCode}");
  //   }
  // }
}
