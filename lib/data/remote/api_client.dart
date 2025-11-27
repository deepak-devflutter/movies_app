import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'responses/movie_response.dart';
import 'responses/movie_detail_response.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: "https://api.themoviedb.org/3")
abstract class TmdbApiClient {
  factory TmdbApiClient(Dio dio, {String baseUrl}) = _TmdbApiClient;

  @GET("/trending/movie/day")
  Future<MovieResponse> getTrendingMovies();

  @GET("/movie/now_playing")
  Future<MovieResponse> getNowPlayingMovies();

  @GET("/search/movie")
  Future<MovieResponse> searchMovies(@Query("query") String query);

  @GET("/movie/{movie_id}")
  Future<MovieDetailResponse> getMovieDetails(@Path("movie_id") int movieId);
}