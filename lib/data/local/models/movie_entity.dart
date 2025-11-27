import 'package:hive/hive.dart';
import '../../../domain/models/movie.dart';

part 'movie_entity.g.dart';

@HiveType(typeId: 0)
class MovieEntity extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String overview;

  @HiveField(3)
  final String? posterPath;

  @HiveField(4)
  final String? backdropPath;

  @HiveField(5)
  final double voteAverage;

  @HiveField(6)
  final String releaseDate;

  @HiveField(7)
  final List<int> genreIds;

  @HiveField(8)
  final List<String>? genres;

  @HiveField(9)
  final int? runtime;

  @HiveField(10)
  final String? tagline;

  MovieEntity({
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

  factory MovieEntity.fromDomain(Movie movie) {
    return MovieEntity(
      id: movie.id,
      title: movie.title,
      overview: movie.overview,
      posterPath: movie.posterPath,
      backdropPath: movie.backdropPath,
      voteAverage: movie.voteAverage,
      releaseDate: movie.releaseDate,
      genreIds: movie.genreIds,
      genres: movie.genres,
      runtime: movie.runtime,
      tagline: movie.tagline,
    );
  }

  Movie toDomain() {
    return Movie(
      id: id,
      title: title,
      overview: overview,
      posterPath: posterPath,
      backdropPath: backdropPath,
      voteAverage: voteAverage,
      releaseDate: releaseDate,
      genreIds: genreIds,
      genres: genres,
      runtime: runtime,
      tagline: tagline,
    );
  }
}