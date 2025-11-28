import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/providers/root_providers.dart';
import 'core/router/router.dart';
import 'core/theme/app_theme.dart';

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: RootProviders.getProviders,
      child: MaterialApp.router(
        title: 'Movies - Film & Television Production',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppTheme.primary,
          scaffoldBackgroundColor: AppTheme.primaryDark,
          textTheme: GoogleFonts.poppinsTextTheme(
            ThemeData.dark().textTheme,
          ),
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