import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';
import '../config.dart';

class MovieService {
  final String _base = 'https://api.themoviedb.org/3';

  Future<List<Movie>> fetchPopular({int page = 1}) async {
    final url = Uri.parse('$_base/movie/popular?api_key=$TMDB_API_KEY&language=en-US&page=$page');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);
      final results = (json['results'] as List).map((e) => Movie.fromJson(e)).toList();
      return results;
    } else {
      throw Exception('Failed to load popular');
    }
  }

  Future<List<Movie>> searchMovies(String query) async {
    if (query.trim().isEmpty) return [];
    final url = Uri.parse('$_base/search/movie?api_key=$TMDB_API_KEY&language=en-US&query=${Uri.encodeQueryComponent(query)}');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);
      final results = (json['results'] as List).map((e) => Movie.fromJson(e)).toList();
      return results;
    } else {
      throw Exception('Search failed');
    }
  }
}
