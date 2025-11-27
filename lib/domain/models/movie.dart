import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final String releaseDate;
  final List<int> genreIds;
  final List<String>? genres;
  final int? runtime;
  final String? tagline;

  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    required this.voteAverage,
    required this.releaseDate,
    required this.genreIds,
    this.genres,
    this.runtime,
    this.tagline,
  });

  String get posterUrl => posterPath != null
      ? 'https://image.tmdb.org/t/p/w500$posterPath'
      : 'https://via.placeholder.com/300x450/8B0000/FFFFFF?text=${Uri.encodeComponent(title)}';

  String get backdropUrl => backdropPath != null
      ? 'https://image.tmdb.org/t/p/original$backdropPath'
      : posterUrl;

  int get releaseYear {
    try {
      return DateTime.parse(releaseDate).year;
    } catch (e) {
      return DateTime.now().year;
    }
  }

  String get formattedRating => voteAverage.toStringAsFixed(1);

  @override
  List<Object?> get props => [
    id,
    title,
    overview,
    posterPath,
    backdropPath,
    voteAverage,
    releaseDate,
    genreIds,
    genres,
    runtime,
    tagline,
  ];
}
