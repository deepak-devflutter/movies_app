import '../repositories/movie_repository.dart';
import '../models/movie.dart';
import '../../core/utils/result.dart';

class ToggleBookmark {
  final MovieRepository repository;

  ToggleBookmark(this.repository);
  Future<Result<bool>> call(Movie movie) async {
    return await repository.toggleBookmark(movie);
  }
}
