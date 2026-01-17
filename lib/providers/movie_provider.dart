import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../utils/storage_helper.dart';

class MovieProvider extends ChangeNotifier {
  final MovieService _service = MovieService();

  List<Movie> movies = [];
  bool loading = false;
  String? error;

  List<int> favorites = [];
  List<int> watchlist = [];

  Future<void> init() async {
    favorites = await StorageHelper.readIds(StorageHelper.favKey);
    watchlist = await StorageHelper.readIds(StorageHelper.watchKey);
    await fetchPopular();
  }

  Future<void> fetchPopular() async {
    loading = true; error = null; notifyListeners();
    try {
      movies = await _service.fetchPopular();
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false; notifyListeners();
    }
  }

  Future<List<Movie>> search(String q) => _service.searchMovies(q);

  bool isFav(int id) => favorites.contains(id);
  bool isWatch(int id) => watchlist.contains(id);

  void toggleFav(int id) {
    if (favorites.contains(id)) favorites.remove(id); else favorites.add(id);
    StorageHelper.writeIds(StorageHelper.favKey, favorites);
    notifyListeners();
  }

  void toggleWatch(int id) {
    if (watchlist.contains(id)) watchlist.remove(id); else watchlist.add(id);
    StorageHelper.writeIds(StorageHelper.watchKey, watchlist);
    notifyListeners();
  }
}
