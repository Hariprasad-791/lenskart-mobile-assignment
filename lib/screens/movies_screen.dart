import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';
import '../widgets/movie_card.dart';
import 'details_screen.dart';

class MoviesScreen extends StatefulWidget {
  @override
  _MoviesScreenState createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {

  final TextEditingController _search = TextEditingController();
  String query = "";

@override
void initState() {
  super.initState();

  WidgetsBinding.instance.addPostFrameCallback((_) {
    Provider.of<MovieProvider>(context, listen: false).fetchPopular();
  });
}


  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<MovieProvider>(context);

    if (prov.loading) {
      return Center(child: CircularProgressIndicator());
    }

    final movies = prov.movies
        .where((m) =>
            m.title.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: "Search movies...",
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => query = v),
            ),
          ),

          Expanded(
            child: movies.isEmpty
                ? Center(child: Text("No movies found"))
                : ListView.builder(
                    itemCount: movies.length,
                    itemBuilder: (_, i) {
                      final m = movies[i];

                      return MovieCard(
                        movie: m,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailsScreen(movie: m),
                          ),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(
                                prov.isFav(m.id)
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: Colors.red,
                              ),
                              onPressed: () => prov.toggleFav(m.id),
                            ),
                            IconButton(
                              icon: Icon(
                                prov.isWatch(m.id)
                                    ? Icons.watch_later
                                    : Icons.add,
                              ),
                              onPressed: () => prov.toggleWatch(m.id),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
