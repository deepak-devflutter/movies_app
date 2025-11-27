import 'package:go_router/go_router.dart';

import '../../presentation/bookmarks/pages/bookmarks_page.dart';
import '../../presentation/details/pages/movie_details_page.dart';
import '../../presentation/home/pages/home_page.dart';
import '../../presentation/search/pages/search_page.dart';
import '../../presentation/static_pages/about_page.dart';
import '../../presentation/static_pages/contact_page.dart';
import '../../presentation/static_pages/privacy_page.dart';
import '../../presentation/static_pages/terms_page.dart';
import '../constants/route_names.dart';
import '../widgets/main_layout.dart';


final router = GoRouter(
  initialLocation: RouteNames.home,
  routes: [
    ShellRoute(
      builder: (context, state, child) => MainLayout(child: child),
      routes: [
        GoRoute(
          path: RouteNames.home,
          name: 'home',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: RouteNames.movieDetails,
          name: 'movie-details',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return MovieDetailsPage(movieId: id);
          },
        ),
        GoRoute(
          path: RouteNames.bookmarks,
          name: 'bookmarks',
          builder: (context, state) => const BookmarksPage(),
        ),
        GoRoute(
          path: RouteNames.search,
          name: 'search',
          builder: (context, state) => const SearchPage(),
        ),
        GoRoute(
          path: RouteNames.about,
          name: 'about',
          builder: (context, state) => const AboutPage(),
        ),
        GoRoute(
          path: RouteNames.privacy,
          name: 'privacy',
          builder: (context, state) => const PrivacyPage(),
        ),
        GoRoute(
          path: RouteNames.terms,
          name: 'terms',
          builder: (context, state) => const TermsPage(),
        ),
        GoRoute(
          path: RouteNames.contact,
          name: 'contact',
          builder: (context, state) => const ContactPage(),
        ),
      ],
    ),
  ],
);