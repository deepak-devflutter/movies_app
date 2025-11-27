import '../repositories/movie_repository.dart';
import '../models/movie.dart';
import '../../core/utils/result.dart';

class SearchMovies {
  final MovieRepository repository;

  SearchMovies(this.repository);

  Future<Result<List<Movie>>> call(String query) async {
    if (query.trim().isEmpty) {
      return const Result.success([]);
    }
    return await repository.searchMovies(query);
  }
}