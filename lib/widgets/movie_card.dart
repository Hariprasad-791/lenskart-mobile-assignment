import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../config.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  final Widget? trailing;

  const MovieCard({required this.movie, required this.onTap, this.trailing, Key? key}): super(key: key);

  @override
  Widget build(BuildContext context) {
    final poster = movie.posterPath.isNotEmpty ? '$TMDB_IMAGE_BASE${movie.posterPath}' : null;
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      leading: poster != null
          ? SizedBox(width: 60, child: CachedNetworkImage(imageUrl: poster, fit: BoxFit.cover))
          : Container(width: 60, color: Colors.grey),
      title: Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(movie.releaseDate),
      trailing: trailing,
      onTap: onTap,
    );
  }
}
