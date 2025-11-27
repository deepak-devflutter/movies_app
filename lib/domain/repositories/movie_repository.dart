import '../models/movie.dart';
import '../../core/utils/result.dart';

abstract class MovieRepository {
  Future<Result<List<Movie>>> getTrendingMovies();
  Future<Result<List<Movie>>> getNowPlayingMovies();
  Future<Result<List<Movie>>> searchMovies(String query);
  Future<Result<Movie>> getMovieDetails(int movieId);
  Future<Result<bool>> toggleBookmark(Movie movie);
  Future<Result<List<Movie>>> getBookmarks();
  Future<bool> isBookmarked(int movieId);
}