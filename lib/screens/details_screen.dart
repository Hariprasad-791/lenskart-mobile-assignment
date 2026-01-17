import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../models/movie.dart';
import '../config.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DetailsScreen extends StatelessWidget {
  final Movie movie;
  const DetailsScreen({required this.movie, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final banner = movie.backdropPath.isNotEmpty ? '$TMDB_IMAGE_BASE${movie.backdropPath}' : (movie.posterPath.isNotEmpty ? '$TMDB_IMAGE_BASE${movie.posterPath}' : null);
    final ratingPercent = (movie.voteAverage / 10.0).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (banner != null) CachedNetworkImage(imageUrl: banner, width: double.infinity, height: 200, fit: BoxFit.cover),
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Row(children: [
                    CircularPercentIndicator(
                      radius: 48.0,
                      lineWidth: 6.0,
                      percent: ratingPercent,
                      center: Text('${(movie.voteAverage).toStringAsFixed(1)}'),
                      progressColor: Theme.of(context).primaryColor,
                    ),
                    SizedBox(width: 12),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Release: ${movie.releaseDate}'),
                      SizedBox(height: 6),
                      Text('Genres: ${movie.genreIds.join(', ')}') // TMDB returns ids; mapping to names would require extra call - acceptable for assignment
                    ])
                  ]),
                  SizedBox(height: 12),
                  Text(movie.overview),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    icon: Icon(Icons.play_arrow),
                    label: Text('Play Now'),
                    onPressed: () {
                      // In-app notification as SnackBar
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Movie is Playing')));
                    }
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
