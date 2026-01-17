import '../models/movie.dart';

class MovieService {
  Future<List<Movie>> fetchPopular({int page = 1}) async {
    // MOCK DATA (Offline)
    await Future.delayed(Duration(seconds: 1)); // simulate loading

    return [
      Movie(
        id: 1,
        title: "Inception",
        overview: "A skilled thief enters dreams to steal secrets.",
        posterPath: "",
        backdropPath: "",
        releaseDate: "2010-07-16",
        voteAverage: 8.8,
        genreIds: [28, 878],
      ),
      Movie(
        id: 2,
        title: "Interstellar",
        overview: "Explorers travel through a wormhole in space.",
        posterPath: "",
        backdropPath: "",
        releaseDate: "2014-11-07",
        voteAverage: 8.6,
        genreIds: [12, 18, 878],
      ),
      Movie(
        id: 3,
        title: "The Dark Knight",
        overview: "Batman faces the Joker in Gotham City.",
        posterPath: "",
        backdropPath: "",
        releaseDate: "2008-07-18",
        voteAverage: 9.0,
        genreIds: [18, 28],
      ),
    ];
  }

  Future<List<Movie>> searchMovies(String query) async {
    final movies = await fetchPopular();
    return movies
        .where((m) =>
            m.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
