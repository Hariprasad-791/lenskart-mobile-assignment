import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';
import '../widgets/movie_card.dart';
import 'details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<MovieProvider>(context);
    final favIds = prov.favorites.toSet();

    final favMovies = prov.movies.where((m) => favIds.contains(m.id)).toList();

    return SafeArea(
      child: favMovies.isEmpty
        ? Center(child: Text('No favourites yet'))
        : ListView.builder(
            itemCount: favMovies.length,
            itemBuilder: (ctx, i) {
              final m = favMovies[i];
              return MovieCard(
                movie: m,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsScreen(movie: m))),
                trailing: IconButton(icon: Icon(Icons.remove_circle), onPressed: () => prov.toggleFav(m.id)),
              );
            }
          )
    );
  }
}
