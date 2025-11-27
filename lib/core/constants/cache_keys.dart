
class CacheKeys {
  //  Movie List Cache Keys 

  static const String trendingMovies = 'trending_movies';
  static const String nowPlayingMovies = 'now_playing_movies';
  static const String popularMovies = 'popular_movies';
  static const String topRatedMovies = 'top_rated_movies';
  static const String upcomingMovies = 'upcoming_movies';

  //  Search Cache Keys 

  static const String searchResults = 'search_results_';
  static const String searchHistory = 'search_history';

  //  Movie Details Cache Keys 

  static const String movieDetails = 'movie_details_';

  //  Timestamp Cache Keys 

  static const String lastUpdate = 'last_update_';

  //  User Data Cache Keys 

  static const String bookmarkedMovies = 'bookmarked_movies';
  static const String watchlist = 'watchlist';
  static const String recentlyViewed = 'recently_viewed';

  //  Cache Duration 

  /// Cache duration for trending movies (5 minutes)
  static const Duration trendingCacheDuration = Duration(minutes: 5);

  /// Cache duration for now playing movies (30 minutes)
  static const Duration nowPlayingCacheDuration = Duration(minutes: 30);

  /// Cache duration for movie details (1 day)
  static const Duration movieDetailsCacheDuration = Duration(days: 1);

  /// Cache duration for search results (15 minutes)
  static const Duration searchCacheDuration = Duration(minutes: 15);

  //  Helper Methods 

  /// Generate cache key for movie details
  static String getMovieDetailsKey(int movieId) => '$movieDetails$movieId';

  /// Generate cache key for search results
  static String getSearchResultsKey(String query) => '$searchResults$query';

  /// Generate cache key for last update timestamp
  static String getLastUpdateKey(String key) => '$lastUpdate$key';
}