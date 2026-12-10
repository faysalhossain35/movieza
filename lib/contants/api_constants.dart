import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String apiKey = dotenv.get('MOVIES_API_KEY');
  static String bearerToken = dotenv.get('MOVIES_BEARERTOKEN');
  static String apiBaseUrl = dotenv.get('BASE_URL');
  static String imageBaseUrl = dotenv.get('IMAGE_BASE_URL');
  static Map<String, String> get header => {
    'accept': 'application/json',
    if (bearerToken.trim().isNotEmpty)
      'Authorization': 'Bearer ${bearerToken.trim()}',
  };
}
