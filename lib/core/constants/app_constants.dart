class AppConstants {
  static const String appName = 'Movies';
  static const String appTagline = 'Film & Television Production';


  static const String supportEmail = 'support@movies.app';
  static const String websiteUrl = 'https://movies.app';


  static const String instagramUrl = 'https://instagram.com/moviesapp';
  static const String twitterUrl = 'https://twitter.com/moviesapp';
  static const String linkedinUrl = 'https://linkedin.com/company/moviesapp';

  //Search Configuration

  /// Debounce delay for search (milliseconds)
  static const int searchDebounceMs = 500;

  /// Minimum characters to trigger search
  static const int minSearchLength = 2;

  /// Maximum search history items
  static const int maxSearchHistoryItems = 20;

  //Pagination

  static const int itemsPerPage = 20;
  static const int initialPage = 1;

  //  UI Configuration 

  /// Breakpoint for mobile devices
  static const double mobileBreakpoint = 768;

  /// Breakpoint for tablet devices
  static const double tabletBreakpoint = 1200;

  /// Animation duration
  static const Duration animationDuration = Duration(milliseconds: 300);

  /// Shimmer animation duration
  static const Duration shimmerDuration = Duration(milliseconds: 1500);

  //  Share Configuration 

  /// Deep link base URL
  static const String deepLinkBaseUrl = 'https://movies.app';

  /// Generate share text for movie
  static String getMovieShareText(String title, int movieId) {
    return 'Check out $title on Movies!\n$deepLinkBaseUrl/movie/$movieId';
  }

  //  Error Messages 

  static const String genericErrorMessage = 'An error occurred. Please try again.';
  static const String networkErrorMessage = 'No internet connection. Please check your network.';
  static const String timeoutErrorMessage = 'Request timeout. Please try again.';
  static const String serverErrorMessage = 'Server error. Please try again later.';
  static const String notFoundErrorMessage = 'Resource not found.';

  //  Success Messages 

  static const String bookmarkAddedMessage = 'Added to bookmarks';
  static const String bookmarkRemovedMessage = 'Removed from bookmarks';

  //  Placeholder Text 

  static const String noMoviesFound = 'No movies found';
  static const String noBookmarks = 'No bookmarks yet';
  static const String noSearchResults = 'No results found';
  static const String searchPlaceholder = 'Search for movies...';

}