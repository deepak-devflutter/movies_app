
part of 'home_bloc.dart';

abstract class HomeState extends Equatable {
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}
class HomeLoading extends HomeState {}
class HomeLoaded extends HomeState {
  final List<Movie> trendingMovies;
  final List<Movie> nowPlayingMovies;
  final bool isFromCache;

  HomeLoaded({
    required this.trendingMovies,
    required this.nowPlayingMovies,
    this.isFromCache = false,
  });

  @override
  List<Object?> get props => [trendingMovies, nowPlayingMovies, isFromCache];
}

class HomeError extends HomeState {
  final String message;
  final List<Movie>? cachedTrending;
  final List<Movie>? cachedNowPlaying;

  HomeError({
    required this.message,
    this.cachedTrending,
    this.cachedNowPlaying,
  });

  bool get hasCachedData =>
      (cachedTrending?.isNotEmpty ?? false) ||
          (cachedNowPlaying?.isNotEmpty ?? false);

  @override
  List<Object?> get props => [message, cachedTrending, cachedNowPlaying];
}

