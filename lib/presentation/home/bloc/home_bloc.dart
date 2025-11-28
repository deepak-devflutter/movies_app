import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/models/movie.dart';
import '../../../domain/usecases/get_trending_movies.dart';
import '../../../domain/usecases/get_now_playing_movies.dart';

part 'home_events.dart';
part 'home_states.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetTrendingMovies getTrendingMovies;
  final GetNowPlayingMovies getNowPlayingMovies;

  HomeBloc({
    required this.getTrendingMovies,
    required this.getNowPlayingMovies,
  }) : super(HomeInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
    on<RefreshHomeData>(_onRefreshHomeData);
  }

  Future<void> _onLoadHomeData(LoadHomeData event, Emitter<HomeState> emit) async {
    emit(HomeLoading());

    final trendingResult = await getTrendingMovies();
    final nowPlayingResult = await getNowPlayingMovies();

    if (trendingResult.isSuccess && nowPlayingResult.isSuccess) {
      emit(HomeLoaded(
        trendingMovies: trendingResult.data!,
        nowPlayingMovies: nowPlayingResult.data!,
      ));
    } else if (trendingResult.isSuccess || nowPlayingResult.isSuccess) {
      emit(HomeLoaded(
        trendingMovies: trendingResult.data ?? [],
        nowPlayingMovies: nowPlayingResult.data ?? [],
        isFromCache: true,
      ));
    } else {
      emit(HomeError(
        message: trendingResult.failure?.message ?? 'Failed to load movies',
        cachedTrending: trendingResult.data,
        cachedNowPlaying: nowPlayingResult.data,
      ));
    }
  }

  Future<void> _onRefreshHomeData(RefreshHomeData event, Emitter<HomeState> emit) async {
    final currentState = state;
    if (currentState is HomeLoaded) {
      final trendingResult = await getTrendingMovies();
      final nowPlayingResult = await getNowPlayingMovies();

      if (trendingResult.isSuccess && nowPlayingResult.isSuccess) {
        emit(HomeLoaded(
          trendingMovies: trendingResult.data!,
          nowPlayingMovies: nowPlayingResult.data!,
        ));
      }
    } else {
      add(LoadHomeData());
    }
  }
}
