class AppConstants {
  static const String appName = 'Movies';
  static const String appTagline = 'Film & Television Production';


  static const String supportEmail = 'deepak.devflutter@gmail.com';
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
  static const String searchForMovies = 'Search for movies';

  //  Spacing & Padding 

  /// Small spacing (8px)
  static const double spacingSmall = 8.0;

  /// Medium spacing (12px)
  static const double spacingMedium = 12.0;

  /// Default spacing (16px)
  static const double spacingDefault = 16.0;

  /// Large spacing (20px)
  static const double spacingLarge = 20.0;

  /// Extra large spacing (24px)
  static const double spacingXLarge = 24.0;

  /// Extra extra large spacing (32px)
  static const double spacingXXLarge = 32.0;

  /// Extra extra extra large spacing (48px)
  static const double spacingXXXLarge = 48.0;

  /// Extra extra extra extra large spacing (60px)
  static const double spacingXXXXLarge = 60.0;

  /// Mobile padding
  static const double paddingMobile = 16.0;

  /// Desktop padding
  static const double paddingDesktop = 32.0;

  /// Static page padding mobile
  static const double paddingStaticPageMobile = 24.0;

  /// Static page padding desktop
  static const double paddingStaticPageDesktop = 48.0;

  /// Footer padding mobile
  static const double paddingFooterMobile = 24.0;

  /// Footer padding desktop
  static const double paddingFooterDesktop = 48.0;

  //  Font Sizes 

  /// Extra small font size (10px)
  static const double fontSizeXS = 10.0;

  /// Small font size (12px)
  static const double fontSizeSmall = 12.0;

  /// Default font size (14px)
  static const double fontSizeDefault = 14.0;

  /// Medium font size (16px)
  static const double fontSizeMedium = 16.0;

  /// Large font size (18px)
  static const double fontSizeLarge = 18.0;

  /// Extra large font size (24px)
  static const double fontSizeXLarge = 24.0;

  /// Extra extra large font size (28px)
  static const double fontSizeXXLarge = 28.0;

  /// Extra extra extra large font size (32px)
  static const double fontSizeXXXLarge = 32.0;

  /// Extra extra extra extra large font size (36px)
  static const double fontSizeXXXXLarge = 36.0;

  //  Grid Configuration 

  /// Grid cross axis count for mobile
  static const int gridCrossAxisCountMobile = 2;

  /// Grid cross axis count for tablet
  static const int gridCrossAxisCountTablet = 3;

  /// Grid cross axis count for desktop
  static const int gridCrossAxisCountDesktop = 4;

  /// Grid child aspect ratio
  static const double gridChildAspectRatio = 0.65;

  /// Grid cross axis spacing
  static const double gridCrossAxisSpacing = 16.0;

  /// Grid main axis spacing
  static const double gridMainAxisSpacing = 16.0;

  //  Hero Section 

  /// Hero section height mobile
  static const double heroHeightMobile = 500.0;

  /// Hero section height desktop
  static const double heroHeightDesktop = 700.0;

  /// Hero section padding horizontal mobile
  static const double heroPaddingHorizontalMobile = 24.0;

  /// Hero section padding horizontal desktop
  static const double heroPaddingHorizontalDesktop = 48.0;

  //  Movie Details 

  /// Movie details backdrop height mobile
  static const double movieBackdropHeightMobile = 400.0;

  /// Movie details backdrop height desktop
  static const double movieBackdropHeightDesktop = 600.0;

  //  Animation Delays 

  /// Animation delay short (200ms)
  static const int animationDelayShortMs = 200;

  /// Animation delay medium (300ms)
  static const int animationDelayMediumMs = 300;

  /// Animation delay long (500ms)
  static const int animationDelayLongMs = 500;

  /// Animation delay extra long (600ms)
  static const int animationDelayXLongMs = 600;

  //  Icon Sizes 

  /// Small icon size (16px)
  static const double iconSizeSmall = 16.0;

  /// Default icon size (24px)
  static const double iconSizeDefault = 24.0;

  /// Medium icon size (28px)
  static const double iconSizeMedium = 28.0;

  /// Large icon size (48px)
  static const double iconSizeLarge = 48.0;

  /// Extra large icon size (100px)
  static const double iconSizeXLarge = 100.0;


  //  Refresh Delay 

  /// Refresh indicator delay (1 second)
  static const Duration refreshDelay = Duration(seconds: 1);

  //  Hero Carousel 

  /// Hero carousel duration (10 seconds)
  static const Duration heroCarouselDuration = Duration(seconds: 10);

}