import 'package:http/http.dart' as http;
import 'dart:convert';

class NewsDataService {
  static const String _baseUrl = 'https://newsdata.io/api/1';
  static const String _apiKey = 'pub_ce3de4eae8c346e7adda37f2a55c86b1';

  Future<Map<String, dynamic>> getLatestNews({
    String? country,
    String? category,
    String? search,
  }) async {
    try {
      String url = '$_baseUrl/latest?apikey=$_apiKey';

      if (country != null && country.isNotEmpty) {
        url += '&country=$country';
      }

      if (category != null && category.isNotEmpty) {
        url += '&category=$category';
      }

      if (search != null && search.isNotEmpty) {
        url += '&q=$search';
      }

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching news: $e');
    }
  }

  Future<Map<String, dynamic>> searchNews({
    required String query,
    String? country,
    String? category,
  }) async {
    try {
      String url = '$_baseUrl/latest?apikey=$_apiKey&q=$query';

      if (country != null && country.isNotEmpty) {
        url += '&country=$country';
      }

      if (category != null && category.isNotEmpty) {
        url += '&category=$category';
      }

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to search news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching news: $e');
    }
  }

  Future<Map<String, dynamic>> getNewsByCountry(String countryCode) async {
    try {
      final String url = '$_baseUrl/latest?apikey=$_apiKey&country=$countryCode';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to load news by country: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching news by country: $e');
    }
  }

  Future<Map<String, dynamic>> getNewsByCategory(String category) async {
    try {
      final String url =
          '$_baseUrl/latest?apikey=$_apiKey&category=$category';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to load news by category: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching news by category: $e');
    }
  }
}
