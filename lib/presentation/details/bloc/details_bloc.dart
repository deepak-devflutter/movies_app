import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/models/movie.dart';
import '../../../domain/usecases/get_movie_details.dart';
import '../../../domain/usecases/toggle_bookmark.dart';
import '../../../domain/usecases/is_bookmarked.dart';

part 'details_events.dart';
part 'details_states.dart';

class DetailsBloc extends Bloc<DetailsEvent, DetailsState> {
  final GetMovieDetails getMovieDetails;
  final ToggleBookmark toggleBookmark;
  final IsBookmarked isBookmarked;

  DetailsBloc({
    required this.getMovieDetails,
    required this.toggleBookmark,
    required this.isBookmarked,
  }) : super(DetailsInitial()) {
    on<LoadMovieDetails>(_onLoadMovieDetails);
    on<ToggleMovieBookmark>(_onToggleMovieBookmark);
  }

  Future<void> _onLoadMovieDetails(
      LoadMovieDetails event,
      Emitter<DetailsState> emit,
      ) async {
    emit(DetailsLoading());

    final result = await getMovieDetails(event.movieId);

    if (result.isSuccess) {
      // Check if bookmarked
      final isBookmarked = await _checkIfBookmarked(result.data!.id);
      emit(DetailsLoaded(movie: result.data!, isBookmarked: isBookmarked));
    } else {
      emit(DetailsError(result.failure?.message ?? 'Failed to load movie details'));
    }
  }

  Future<void> _onToggleMovieBookmark(
      ToggleMovieBookmark event,
      Emitter<DetailsState> emit,
      ) async {
    final currentState = state;
    if (currentState is DetailsLoaded) {
      final result = await toggleBookmark(event.movie);

      if (result.isSuccess) {
        emit(currentState.copyWith(isBookmarked: result.data!));
      }
    }
  }

  Future<bool> _checkIfBookmarked(int movieId) async {
    return await isBookmarked(movieId);
  }
}