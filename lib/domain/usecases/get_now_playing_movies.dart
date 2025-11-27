import '../repositories/movie_repository.dart';
import '../models/movie.dart';
import '../../core/utils/result.dart';

class GetNowPlayingMovies {
  final MovieRepository repository;

  GetNowPlayingMovies(this.repository);

  Future<Result<List<Movie>>> call() async {
    return await repository.getNowPlayingMovies();
  }
}
