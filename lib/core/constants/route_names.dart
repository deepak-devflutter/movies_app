class RouteNames {
  //  Main Routes 

  static const String home = '/';
  static const String movieDetails = '/movie/:id';
  static const String bookmarks = '/bookmarks';
  static const String search = '/search';

  //  Static Pages 

  static const String about = '/about';
  static const String privacy = '/privacy';
  static const String terms = '/terms';
  static const String contact = '/contact';

  //  Additional Routes 

  static const String popular = '/popular';
  static const String topRated = '/top-rated';
  static const String upcoming = '/upcoming';
  static const String genres = '/genres';

  //  Helper Methods 

  /// Generate route for movie details
  static String getMovieDetailsRoute(int movieId) => '/movie/$movieId';

  /// Generate route for genre
  static String getGenreRoute(int genreId) => '/genres/$genreId';
}