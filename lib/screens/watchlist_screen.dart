import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';
import '../widgets/movie_card.dart';
import 'details_screen.dart';

class WatchlistScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<MovieProvider>(context);
    final ids = prov.watchlist.toSet();
    final movies = prov.movies.where((m) => ids.contains(m.id)).toList();

    return SafeArea(
      child: movies.isEmpty ? Center(child: Text('No watchlist items')) : ListView.builder(
        itemCount: movies.length,
        itemBuilder: (_, i) {
          final m = movies[i];
          return MovieCard(
            movie: m,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsScreen(movie: m))),
            trailing: IconButton(icon: Icon(Icons.remove_circle), onPressed: () => prov.toggleWatch(m.id)),
          );
        }
      )
    );
  }
}
