import 'package:flutter/material.dart';

import 'core/router/router.dart';
import 'core/theme/app_theme.dart';

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});



  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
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
      ),
      routerConfig: router,
    );
  }
}
