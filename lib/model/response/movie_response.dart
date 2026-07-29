class MovieResponse {
  final int page;
  final List<Movie> movies;
  final int totalPages;
  final int totalResults;

  const MovieResponse(
    this.page,
    this.movies,
    this.totalPages,
    this.totalResults,
  );

  factory MovieResponse.fromJson(Map<String, dynamic> json) {
    return MovieResponse(
      json['page'],
      (json['results'] as List).map((movie) => Movie.fromJson(movie)).toList(),
      json['total_pages'],
      json['total_results'],
    );
  }
}

class Movie {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String releaseDate;
  final double voteAverage;

  const Movie(
    this.id,
    this.title,
    this.overview,
    this.posterPath,
    this.releaseDate,
    this.voteAverage,
  );

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      json['id'],
      json['title'],
      json['overview'],
      json['poster_path'],
      json['release_date'],
      (json['vote_average'] as num).toDouble(),
    );
  }

  @override
  String toString() {
    return '$id, $title, $releaseDate, $voteAverage';
  }
}
