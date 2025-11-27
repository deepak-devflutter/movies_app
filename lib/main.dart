import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/router/router.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/hive_box_names.dart';
import 'core/di/injection.dart';
import 'data/local/models/movie_entity.dart';
import 'presentation/home/bloc/home_bloc.dart';
import 'presentation/search/bloc/search_bloc.dart';
import 'presentation/details/bloc/details_bloc.dart';
import 'presentation/bookmarks/bloc/bookmarks_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(MovieEntityAdapter());
  await Hive.openBox<MovieEntity>(HiveBoxNames.bookmarks);
  await Hive.openBox<MovieEntity>(HiveBoxNames.movies);
  await Hive.openBox(HiveBoxNames.cache);

  await setupDependencies();
  verifyDependencies();

  runApp(const MoviesApp());
}

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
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
      ],
      child: MaterialApp.router(
        title: 'Movies - Film & Television Production',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppTheme.primary,
          scaffoldBackgroundColor: AppTheme.primaryDark,
          // textTheme: GoogleFonts.poppinsTextTheme(
          //   ThemeData.dark().textTheme,
          // ),
          colorScheme: const ColorScheme.dark(
            primary: AppTheme.primaryAccent,
            secondary: AppTheme.primaryLightAccent,
            surface: AppTheme.primary,
          ),
          useMaterial3: true,
        ),
        routerConfig: router,
      ),
    );
  }
}