import '../repositories/movie_repository.dart';

class IsBookmarked {
  final MovieRepository repository;

  IsBookmarked(this.repository);

  Future<bool> call(int movieId) async {
    return await repository.isBookmarked(movieId);
  }
}

