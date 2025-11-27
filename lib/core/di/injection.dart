import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import '../../data/local/models/movie_entity.dart';
import '../../data/remote/api_client.dart';
import '../../data/repositories/movie_repository_impl.dart';
import '../../domain/repositories/movie_repository.dart';
import '../../domain/usecases/get_trending_movies.dart';
import '../../domain/usecases/get_now_playing_movies.dart';
import '../../domain/usecases/search_movies.dart';
import '../../domain/usecases/get_movie_details.dart';
import '../../domain/usecases/toggle_bookmark.dart';
import '../../domain/usecases/get_bookmarks.dart';
import '../../domain/usecases/is_bookmarked.dart';
import '../../presentation/home/bloc/home_bloc.dart';
import '../../presentation/search/bloc/search_bloc.dart';
import '../../presentation/details/bloc/details_bloc.dart';
import '../../presentation/bookmarks/bloc/bookmarks_bloc.dart';
import '../constants/hive_box_names.dart';
import '../network/dio_client.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  //  External Dependencies 

  // Dio HTTP Client
  getIt.registerLazySingleton<Dio>(() => createDio());

  //  Data Sources 

  // Remote API Client (Retrofit)
  getIt.registerLazySingleton<TmdbApiClient>(
        () => TmdbApiClient(getIt<Dio>()),
  );

  // Local Database (Hive Boxes)


  getIt.registerLazySingleton<Box>(
        () => Hive.box(HiveBoxNames.cache),
    instanceName: 'cacheBox',
  );

  getIt.registerLazySingleton<Box<MovieEntity>>(
        () => Hive.box<MovieEntity>(HiveBoxNames.movies),
    instanceName: 'moviesBox',
  );

  getIt.registerLazySingleton<Box<MovieEntity>>(
        () => Hive.box<MovieEntity>(HiveBoxNames.bookmarks),
    instanceName: 'bookmarksBox',
  );

  //  Repositories 

  // Movie Repository Implementation
  getIt.registerLazySingleton<MovieRepository>(
        () => MovieRepositoryImpl(
      apiClient: getIt<TmdbApiClient>(),
          cacheBox: getIt<Box>(instanceName: 'cacheBox'),
          moviesBox: getIt<Box<MovieEntity>>(instanceName: 'moviesBox'),
          bookmarksBox: getIt<Box<MovieEntity>>(instanceName: 'bookmarksBox'),
    ),
  );

  //  Use Cases 

  // Trending Movies Use Case
  getIt.registerLazySingleton<GetTrendingMovies>(
        () => GetTrendingMovies(getIt<MovieRepository>()),
  );

  // Now Playing Movies Use Case
  getIt.registerLazySingleton<GetNowPlayingMovies>(
        () => GetNowPlayingMovies(getIt<MovieRepository>()),
  );

  // Search Movies Use Case
  getIt.registerLazySingleton<SearchMovies>(
        () => SearchMovies(getIt<MovieRepository>()),
  );

  // Movie Details Use Case
  getIt.registerLazySingleton<GetMovieDetails>(
        () => GetMovieDetails(getIt<MovieRepository>()),
  );

  // Toggle Bookmark Use Case
  getIt.registerLazySingleton<ToggleBookmark>(
        () => ToggleBookmark(getIt<MovieRepository>()),
  );

  // Get Bookmarks Use Case
  getIt.registerLazySingleton<GetBookmarks>(
        () => GetBookmarks(getIt<MovieRepository>()),
  );

  // Is Bookmarked Use Case
  getIt.registerLazySingleton<IsBookmarked>(
        () => IsBookmarked(getIt<MovieRepository>()),
  );

  //  BLoCs 

  // Home BLoC (Factory - new instance each time)
  getIt.registerFactory<HomeBloc>(
        () => HomeBloc(
      getTrendingMovies: getIt<GetTrendingMovies>(),
      getNowPlayingMovies: getIt<GetNowPlayingMovies>(),
    ),
  );

  // Search BLoC (Factory)
  getIt.registerFactory<SearchBloc>(
        () => SearchBloc(
      searchMovies: getIt<SearchMovies>(),
    ),
  );

  // Details BLoC (Factory)
  getIt.registerFactory<DetailsBloc>(
        () => DetailsBloc(
      getMovieDetails: getIt<GetMovieDetails>(),
      toggleBookmark: getIt<ToggleBookmark>(),
      isBookmarked: getIt<IsBookmarked>(),
    ),
  );

  // Bookmarks BLoC (Factory)
  getIt.registerFactory<BookmarksBloc>(
        () => BookmarksBloc(
      getBookmarks: getIt<GetBookmarks>(),
      toggleBookmark: getIt<ToggleBookmark>(),
    ),
  );
}

// Optional: Reset all dependencies (useful for testing)
Future<void> resetDependencies() async {
  await getIt.reset();
}

// Optional: Check if dependencies are registered
void verifyDependencies() {
  assert(getIt.isRegistered<Dio>(), 'Dio not registered');
  assert(getIt.isRegistered<TmdbApiClient>(), 'TmdbApiClient not registered');
  assert(getIt.isRegistered<MovieRepository>(), 'MovieRepository not registered');
  assert(getIt.isRegistered<HomeBloc>(), 'HomeBloc not registered');
  debugPrint('✅ All dependencies registered successfully');
}