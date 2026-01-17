import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';
import '../widgets/movie_card.dart';
import 'details_screen.dart';

class MoviesScreen extends StatefulWidget { @override _MoviesScreenState createState() => _MoviesScreenState(); }
class _MoviesScreenState extends State<MoviesScreen> {
  final TextEditingController _search = TextEditingController();
  List? searchResults;
  bool searching = false;
  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<MovieProvider>(context);
    if (prov.loading) return Center(child: CircularProgressIndicator());
    if (prov.error != null) return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Text('Error: ${prov.error}'),
      SizedBox(height: 12),
      ElevatedButton(onPressed: prov.fetchPopular, child: Text('Retry'))
    ]));

    final list = (searching ? (searchResults ?? []) : prov.movies);

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              controller: _search,
              decoration: InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search movies...', border: OutlineInputBorder()),
              onChanged: (v) async {
                if (v.trim().isEmpty) { setState(() { searching = false; searchResults = []; }); return; }
                setState(() => searching = true);
                final res = await prov.search(v);
                setState(() { searchResults = res; });
              },
            ),
          ),
          Expanded(
            child: list.isEmpty ? Center(child: Text(searching ? 'No search results' : 'No movies available')) :
            ListView.builder(
              itemCount: list.length,
              itemBuilder: (ctx, i) {
                final m = list[i];
                return MovieCard(
                  movie: m,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsScreen(movie: m))),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(icon: Icon(prov.isFav(m.id) ? Icons.favorite : Icons.favorite_border, color: Colors.red), onPressed: () => prov.toggleFav(m.id)),
                    IconButton(icon: Icon(prov.isWatch(m.id) ? Icons.watch_later : Icons.add), onPressed: () => prov.toggleWatch(m.id)),
                  ]),
                );
              }
            ),
          )
        ],
      ),
    );
  }
}
