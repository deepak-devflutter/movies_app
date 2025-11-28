part of 'details_bloc.dart';


abstract class DetailsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DetailsInitial extends DetailsState {}
class DetailsLoading extends DetailsState {}
class DetailsLoaded extends DetailsState {
  final Movie movie;
  final bool isBookmarked;

  DetailsLoaded({required this.movie, required this.isBookmarked});

  DetailsLoaded copyWith({Movie? movie, bool? isBookmarked}) {
    return DetailsLoaded(
      movie: movie ?? this.movie,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }

  @override
  List<Object?> get props => [movie, isBookmarked];
}

class DetailsError extends DetailsState {
  final String message;

  DetailsError(this.message);

  @override
  List<Object?> get props => [message];
}

