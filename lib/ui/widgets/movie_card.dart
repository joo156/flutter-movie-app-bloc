import 'package:flutter/material.dart';

import '../../constants/app_constants.dart';
import '../../model/response/movie_response.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),

      child: Row(
        children: [
          SizedBox(
            width: 120,
            height: 180,

            child: movie.posterPath == null
                ? const Icon(Icons.movie)
                : Image.network(
                    '${AppConstants.imageBaseUrl}${movie.posterPath}',
                    fit: BoxFit.cover,
                  ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  movie.title,

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(movie.releaseDate),

                const SizedBox(height: 8),

                Text('⭐ ${movie.voteAverage}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
