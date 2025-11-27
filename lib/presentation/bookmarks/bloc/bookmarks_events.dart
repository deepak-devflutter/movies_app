part of 'bookmarks_bloc.dart';

abstract class BookmarksEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadBookmarks extends BookmarksEvent {}
class RemoveBookmark extends BookmarksEvent {
  final Movie movie;

  RemoveBookmark(this.movie);

  @override
  List<Object?> get props => [movie];
}