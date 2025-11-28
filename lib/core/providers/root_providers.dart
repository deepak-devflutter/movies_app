import 'package:flutter_bloc/flutter_bloc.dart';

import '../../presentation/bookmarks/bloc/bookmarks_bloc.dart';
import '../../presentation/details/bloc/details_bloc.dart';
import '../../presentation/home/bloc/home_bloc.dart';
import '../../presentation/search/bloc/search_bloc.dart';
import '../di/injection.dart';

class RootProviders {
  static get getProviders => [
  BlocProvider(
    create: (_) => getIt<HomeBloc>()..add(LoadHomeData()),
  ),
  BlocProvider(
    create: (_) => getIt<SearchBloc>(),
  ),
  BlocProvider(
    create: (_) => getIt<DetailsBloc>(),
  ),
  BlocProvider(
    create: (_) => getIt<BookmarksBloc>()..add(LoadBookmarks()),
  ),
];}
