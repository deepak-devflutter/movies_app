class ApiConstants {

  static const String baseUrl = 'https://api.themoviedb.org/3';

  /// TODO: we can make is more secure by using ENV
  static const String apiKey = 'bbaa09c6edecc4813aaf18005bb9ea87';
  static const String accessToken = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJiYmFhMDljNmVkZWNjNDgxM2FhZjE4MDA1YmI5ZWE4NyIsIm5iZiI6MTc2NDE4NzIxMi44MTIsInN1YiI6IjY5Mjc1YzRjZTBjNGNhZmY5MWE3NTkwNCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.9pE9bIknb8_DftzlAKNN1_dC52GhRUFnKs11aAvzFU8';


  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  static const String imageOriginalUrl = 'https://image.tmdb.org/t/p/original';

  static const String backdropBaseUrl = 'https://image.tmdb.org/t/p/w1280';

  static const String profileBaseUrl = 'https://image.tmdb.org/t/p/w185';


  static const String trendingMoviesEndpoint = '/trending/movie/day';
  static const String nowPlayingEndpoint = '/movie/now_playing';
  static const String searchMovieEndpoint = '/search/movie';
  static const String movieDetailsEndpoint = '/movie/{movie_id}';
  static const String popularMoviesEndpoint = '/movie/popular';
  static const String topRatedMoviesEndpoint = '/movie/top_rated';
  static const String upcomingMoviesEndpoint = '/movie/upcoming';


  static const String languageParam = 'language';
  static const String pageParam = 'page';
  static const String queryParam = 'query';
  static const String regionParam = 'region';

  static const String defaultLanguage = 'en-US';
  static const String defaultRegion = 'US';


  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);


  /// TMDB Free Tier: 40 requests per 10 seconds
  static const int maxRequestsPerTenSeconds = 40;

  /// Recommended delay between requests (in milliseconds)
  static const int requestDelayMs = 250;
}