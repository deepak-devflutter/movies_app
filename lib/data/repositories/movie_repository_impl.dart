import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import '../../core/constants/cache_keys.dart';
import '../../domain/repositories/movie_repository.dart';
import '../../domain/models/movie.dart';
import '../../core/utils/result.dart';
import '../../core/error/failures.dart';
import '../remote/api_client.dart';
import '../local/models/movie_entity.dart';

class MovieRepositoryImpl implements MovieRepository {
  final TmdbApiClient apiClient;
  final Box cacheBox;
  final Box moviesBox;
  final Box bookmarksBox;

  MovieRepositoryImpl({
    required this.apiClient,
    required this.cacheBox,
    required this.moviesBox,
    required this.bookmarksBox,
  });

  @override
  Future<Result<List<Movie>>> getTrendingMovies() async {
    try {
      // Load from cache first
      final cached = _getCachedMovies(CacheKeys.trendingMovies);

      // Try to fetch from network
      try {
        final response = await apiClient.getTrendingMovies();
        final movies = response.results.map((dto) => dto.toDomain()).toList();

        // Update cache
        await _cacheMovies(CacheKeys.trendingMovies, movies);

        return Result.success(movies);
      } catch (e) {
        // If network fails but we have cache, return cache
        if (cached.isNotEmpty) {
          return Result.success(cached);
        }
        rethrow;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        return const Result.failure(NetworkFailure());
      }
      return Result.failure(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Result.failure(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<Movie>>> getNowPlayingMovies() async {
    try {
      final cached = _getCachedMovies(CacheKeys.nowPlayingMovies);

      try {
        final response = await apiClient.getNowPlayingMovies();
        final movies = response.results.map((dto) => dto.toDomain()).toList();

        await _cacheMovies(CacheKeys.nowPlayingMovies, movies);

        return Result.success(movies);
      } catch (e) {
        if (cached.isNotEmpty) {
          return Result.success(cached);
        }
        rethrow;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        return const Result.failure(NetworkFailure());
      }
      return Result.failure(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Result.failure(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<Movie>>> searchMovies(String query) async {
    if (query.isEmpty) {
      return const Result.success([]);
    }

    try {
      final cacheKey = CacheKeys.searchResults + query;
      final cached = _getCachedMovies(cacheKey);

      try {
        final response = await apiClient.searchMovies(query);
        final movies = response.results.map((dto) => dto.toDomain()).toList();

        await _cacheMovies(cacheKey, movies);

        return Result.success(movies);
      } catch (e) {
        if (cached.isNotEmpty) {
          return Result.success(cached);
        }
        rethrow;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        return const Result.failure(NetworkFailure());
      }
      return Result.failure(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Result.failure(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<Movie>> getMovieDetails(int movieId) async {
    try {
      final cacheKey = 'movie_$movieId';

      // Check cache first
      if (cacheBox.containsKey(cacheKey)) {
        final cached = cacheBox.get(cacheKey);
        if (cached != null) {
          final entity = MovieEntity.fromDomain(Movie(
            id: cached['id'],
            title: cached['title'],
            overview: cached['overview'],
            posterPath: cached['posterPath'],
            backdropPath: cached['backdropPath'],
            voteAverage: cached['voteAverage'],
            releaseDate: cached['releaseDate'],
            genreIds: List<int>.from(cached['genreIds']),
            genres: cached['genres'] != null ? List<String>.from(cached['genres']) : null,
            runtime: cached['runtime'],
            tagline: cached['tagline'],
          ));

          // Return cached but still fetch in background
          _fetchMovieDetailsInBackground(movieId, cacheKey);

          return Result.success(entity.toDomain());
        }
      }

      // Fetch from network
      final response = await apiClient.getMovieDetails(movieId);
      final movie = response.toDomain();

      // Cache the result
      await cacheBox.put(cacheKey, {
        'id': movie.id,
        'title': movie.title,
        'overview': movie.overview,
        'posterPath': movie.posterPath,
        'backdropPath': movie.backdropPath,
        'voteAverage': movie.voteAverage,
        'releaseDate': movie.releaseDate,
        'genreIds': movie.genreIds,
        'genres': movie.genres,
        'runtime': movie.runtime,
        'tagline': movie.tagline,
      });

      return Result.success(movie);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        return const Result.failure(NetworkFailure());
      }
      return Result.failure(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Result.failure(ServerFailure(e.toString()));
    }
  }

  Future<void> _fetchMovieDetailsInBackground(int movieId, String cacheKey) async {
    try {
      final response = await apiClient.getMovieDetails(movieId);
      final movie = response.toDomain();

      await cacheBox.put(cacheKey, {
        'id': movie.id,
        'title': movie.title,
        'overview': movie.overview,
        'posterPath': movie.posterPath,
        'backdropPath': movie.backdropPath,
        'voteAverage': movie.voteAverage,
        'releaseDate': movie.releaseDate,
        'genreIds': movie.genreIds,
        'genres': movie.genres,
        'runtime': movie.runtime,
        'tagline': movie.tagline,
      });
    } catch (e) {
      // Ignore errors in background fetch
    }
  }

  @override
  Future<Result<bool>> toggleBookmark(Movie movie) async {
    try {
      final key = 'movie_${movie.id}';
      final isBookmarked = bookmarksBox.containsKey(key);

      if (isBookmarked) {
        await bookmarksBox.delete(key);
      } else {
        final entity = MovieEntity.fromDomain(movie);
        await bookmarksBox.put(key, entity);
      }

      return Result.success(!isBookmarked);
    } catch (e) {
      return Result.failure(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<Movie>>> getBookmarks() async {
    try {
      final entities = bookmarksBox.values.cast<MovieEntity>().toList();
      final movies = entities.map((e) => e.toDomain()).toList();
      return Result.success(movies);
    } catch (e) {
      return Result.failure(CacheFailure(e.toString()));
    }
  }

  @override
  Future<bool> isBookmarked(int movieId) async {
    return bookmarksBox.containsKey('movie_$movieId');
  }

  List<Movie> _getCachedMovies(String key) {
    try {
      final cached = cacheBox.get(key);
      if (cached != null && cached is List) {
        return cached.map((item) {
          final map = Map<String, dynamic>.from(item);
          return Movie(
            id: map['id'],
            title: map['title'],
            overview: map['overview'],
            posterPath: map['posterPath'],
            backdropPath: map['backdropPath'],
            voteAverage: map['voteAverage'],
            releaseDate: map['releaseDate'],
            genreIds: List<int>.from(map['genreIds']),
          );
        }).toList();
      }
    } catch (e) {
      // Ignore cache errors
    }
    return [];
  }

  Future<void> _cacheMovies(String key, List<Movie> movies) async {
    try {
      final data = movies.map((movie) => {
        'id': movie.id,
        'title': movie.title,
        'overview': movie.overview,
        'posterPath': movie.posterPath,
        'backdropPath': movie.backdropPath,
        'voteAverage': movie.voteAverage,
        'releaseDate': movie.releaseDate,
        'genreIds': movie.genreIds,
      }).toList();

      await cacheBox.put(key, data);
      await cacheBox.put(CacheKeys.lastUpdate + key, DateTime.now().toIso8601String());
    } catch (e) {
      // Ignore cache errors
    }
  }
}