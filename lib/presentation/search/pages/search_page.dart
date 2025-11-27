import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:async';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../bloc/search_bloc.dart';
import '../../widgets/movie_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: AppConstants.searchDebounceMs), () {
      context.read<SearchBloc>().add(SearchQueryChanged(query));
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
            'Search Movies',
            style: TextStyle(
              color: Colors.white,
              fontSize: AppConstants.fontSizeXXXLarge,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn().slideX(begin: -0.2, end: 0),
          const SizedBox(height: AppConstants.spacingXLarge),
          _buildSearchField(),
          const SizedBox(height: AppConstants.spacingXXLarge),
          Expanded(
            child: BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                if (state is SearchLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppTheme.primaryLightAccent,
                    ),
                  );
                } else if (state is SearchLoaded) {
                  return _buildSearchResults(state.movies, isMobile);
                } else if (state is SearchError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: const TextStyle(color: AppTheme.primaryLight),
                    ),
                  );
                } else {
                  return _buildInitialState();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: _onSearchChanged,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: AppConstants.searchPlaceholder,
        hintStyle: const TextStyle(color: AppTheme.primaryLight),
        prefixIcon: const Icon(Icons.search, color: AppTheme.primaryLight),
        suffixIcon: _searchController.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear, color: AppTheme.primaryLight),
                onPressed: () {
                  _searchController.clear();
                  context.read<SearchBloc>().add(ClearSearch());
                },
              )
            : null,
        filled: true,
        fillColor: AppTheme.primary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
    ).animate().fadeIn(delay: AppConstants.animationDelayShortMs.ms);
  }

  Widget _buildSearchResults(List<dynamic> movies, bool isMobile) {
    if (movies.isEmpty) {
      return _buildEmptyState();
    }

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
                .fadeIn(delay: (index * 50).ms);
          },
        );
      },
    );
  }

  Widget _buildInitialState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.search,
            size: AppConstants.iconSizeXLarge,
            color: AppTheme.primaryLight,
          ).animate().scale(duration: AppConstants.animationDelayXLongMs.ms),
          const SizedBox(height: AppConstants.spacingXLarge),
          const Text(
            AppConstants.searchForMovies,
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.movie_filter_outlined,
            size: AppConstants.iconSizeXLarge,
            color: AppTheme.primaryLight,
          ).animate().scale(duration: AppConstants.animationDelayXLongMs.ms),
          const SizedBox(height: AppConstants.spacingXLarge),
          const Text(
            AppConstants.noSearchResults,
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
