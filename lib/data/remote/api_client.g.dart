// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_client.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _TmdbApiClient implements TmdbApiClient {
  _TmdbApiClient(
      this._dio, {
        this.baseUrl,
      }) {
    baseUrl ??= 'https://api.themoviedb.org/3';
  }

  final Dio _dio;

  String? baseUrl;

  @override
  Future<MovieResponse> getTrendingMovies() async {
    final queryParameters = <String, dynamic>{};
    final result = await _dio.fetch<Map<String, dynamic>>(
      Options(method: 'GET')
          .compose(_dio.options, '/trending/movie/day',
          queryParameters: queryParameters)
          .copyWith(baseUrl: baseUrl),
    );
    return MovieResponse.fromJson(result.data!);
  }

  @override
  Future<MovieResponse> getNowPlayingMovies() async {
    final queryParameters = <String, dynamic>{};
    final result = await _dio.fetch<Map<String, dynamic>>(
      Options(method: 'GET')
          .compose(_dio.options, '/movie/now_playing',
          queryParameters: queryParameters)
          .copyWith(baseUrl: baseUrl),
    );
    return MovieResponse.fromJson(result.data!);
  }

  @override
  Future<MovieResponse> searchMovies(String query) async {
    final queryParameters = <String, dynamic>{'query': query};
    final result = await _dio.fetch<Map<String, dynamic>>(
      Options(method: 'GET')
          .compose(_dio.options, '/search/movie',
          queryParameters: queryParameters)
          .copyWith(baseUrl: baseUrl),
    );
    return MovieResponse.fromJson(result.data!);
  }

  @override
  Future<MovieDetailResponse> getMovieDetails(int movieId) async {
    final queryParameters = <String, dynamic>{};
    final result = await _dio.fetch<Map<String, dynamic>>(
      Options(method: 'GET')
          .compose(_dio.options, '/movie/$movieId',
          queryParameters: queryParameters)
          .copyWith(baseUrl: baseUrl),
    );
    return MovieDetailResponse.fromJson(result.data!);
  }
}
