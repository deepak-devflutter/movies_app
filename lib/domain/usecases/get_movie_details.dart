import '../repositories/movie_repository.dart';
import '../models/movie.dart';
import '../../core/utils/result.dart';

class GetMovieDetails {
  final MovieRepository repository;

  GetMovieDetails(this.repository);

  Future<Result<Movie>> call(int movieId) async {
    return await repository.getMovieDetails(movieId);
  }
}