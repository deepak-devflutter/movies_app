import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../bloc/bookmarks_bloc.dart';
import '../../widgets/movie_card.dart';

class BookmarksPage extends StatefulWidget {
  const BookmarksPage({super.key});

  @override
  State<BookmarksPage> createState() => _BookmarksPageState();
}

class _BookmarksPageState extends State<BookmarksPage> {
  @override
  void initState() {
    super.initState();
    // Reload bookmarks when page is opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<BookmarksBloc>().add(LoadBookmarks());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < AppConstants.mobileBreakpoint;

    return Padding(
      padding: EdgeInsets.all(isMobile ? AppConstants.paddingMobile : AppConstants.paddingDesktop),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'My Bookmarks',
            style: TextStyle(
              color: Colors.white,
              fontSize: AppConstants.fontSizeXXXLarge,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn().slideX(begin: -0.2, end: 0),
          const SizedBox(height: AppConstants.spacingXLarge),
          Expanded(
            child: BlocBuilder<BookmarksBloc, BookmarksState>(
              builder: (context, state) {
                if (state is BookmarksLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppTheme.primaryLightAccent,
                    ),
                  );
                } else if (state is BookmarksLoaded) {
                  if (state.movies.isEmpty) {
                    return _buildEmptyState();
                  }
                  return _buildBookmarksGrid(state.movies, isMobile);
                } else if (state is BookmarksError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: const TextStyle(color: AppTheme.primaryLight),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookmarksGrid(List<dynamic> movies, bool isMobile) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth < AppConstants.mobileBreakpoint
            ? AppConstants.gridCrossAxisCountMobile
            : (constraints.maxWidth < AppConstants.tabletBreakpoint 
                ? AppConstants.gridCrossAxisCountTablet 
                : AppConstants.gridCrossAxisCountDesktop);

        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: AppConstants.gridChildAspectRatio,
            crossAxisSpacing: AppConstants.gridCrossAxisSpacing,
            mainAxisSpacing: AppConstants.gridMainAxisSpacing,
          ),
          itemCount: movies.length,
          itemBuilder: (context, index) {
            return MovieCard(movie: movies[index])
                .animate()
                .fadeIn(delay: (index * 100).ms);
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.bookmark_border,
            size: AppConstants.iconSizeXLarge,
            color: AppTheme.primaryLight,
          ).animate().scale(duration: AppConstants.animationDelayXLongMs.ms),
          const SizedBox(height: AppConstants.spacingXLarge),
          const Text(
            AppConstants.noBookmarks,
            style: TextStyle(
              color: AppTheme.primaryLight,
              fontSize: AppConstants.fontSizeXLarge,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn(delay: AppConstants.animationDelayShortMs.ms),
        ],
      ),
    );
  }
}
