
part of 'details_bloc.dart';

abstract class DetailsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadMovieDetails extends DetailsEvent {
  final int movieId;

  LoadMovieDetails(this.movieId);

  @override
  List<Object?> get props => [movieId];
}

class ToggleMovieBookmark extends DetailsEvent {
  final Movie movie;

  ToggleMovieBookmark(this.movie);

  @override
  List<Object?> get props => [movie];
}