import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/models/movie.dart';
import '../../../domain/usecases/get_bookmarks.dart';
import '../../../domain/usecases/toggle_bookmark.dart';

part  'bookmarks_states.dart';
part  'bookmarks_events.dart';

class BookmarksBloc extends Bloc<BookmarksEvent, BookmarksState> {
  final GetBookmarks getBookmarks;
  final ToggleBookmark toggleBookmark;

  BookmarksBloc({
    required this.getBookmarks,
    required this.toggleBookmark,
  }) : super(BookmarksInitial()) {
    on<LoadBookmarks>(_onLoadBookmarks);
    on<RemoveBookmark>(_onRemoveBookmark);
  }

  Future<void> _onLoadBookmarks(
      LoadBookmarks event,
      Emitter<BookmarksState> emit,
      ) async {
    emit(BookmarksLoading());

    final result = await getBookmarks();

    if (result.isSuccess) {
      emit(BookmarksLoaded(result.data!));
    } else {
      emit(BookmarksError(result.failure?.message ?? 'Failed to load bookmarks'));
    }
  }

  Future<void> _onRemoveBookmark(
      RemoveBookmark event,
      Emitter<BookmarksState> emit,
      ) async {
    await toggleBookmark(event.movie);
    add(LoadBookmarks());
  }
}