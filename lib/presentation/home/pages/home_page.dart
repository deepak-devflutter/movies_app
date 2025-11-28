import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:movies_app/presentation/static_pages/footer.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../static_pages/hero_section.dart';
import '../bloc/home_bloc.dart';
import '../../widgets/horizontal_movie_list.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_shimmer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<HomeBloc>().add(RefreshHomeData());
        await Future.delayed(AppConstants.refreshDelay);
      },
      child: SingleChildScrollView(
        child: Column(
          children: [
            const HeroSection(),
            const SizedBox(height: AppConstants.spacingXXXXLarge),
            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return _buildLoadingView();
                } else if (state is HomeLoaded) {
                  return _buildLoadedView(context, state);
                } else if (state is HomeError) {
                  if (state.hasCachedData) {
                    return Column(
                      children: [
                        _buildOfflineBanner(),
                        _buildCachedDataView(context, state),
                      ],
                    );
                  }
                  return ErrorView(
                    message: state.message,
                    onRetry: () => context.read<HomeBloc>().add(LoadHomeData()),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            const Footer(),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingView() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: AppConstants.spacingDefault),
      child: Column(
        children: [
          LoadingShimmer(),
          SizedBox(height: AppConstants.spacingXXXXLarge),
          LoadingShimmer(),
        ],
      ),
    );
  }

  Widget _buildLoadedView(BuildContext context, HomeLoaded state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingDefault),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.isFromCache) _buildOfflineBanner(),
          _buildSectionTitle('Trending Now'),
          const SizedBox(height: AppConstants.spacingLarge),
          HorizontalMovieList(movies: state.trendingMovies),
          const SizedBox(height: AppConstants.spacingXXXXLarge),
          _buildSectionTitle('Now Playing'),
          const SizedBox(height: AppConstants.spacingLarge),
          HorizontalMovieList(movies: state.nowPlayingMovies),
          const SizedBox(height: 60),
        ],
      ),
    );
  }

  Widget _buildCachedDataView(BuildContext context, HomeError state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingDefault),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.cachedTrending?.isNotEmpty ?? false) ...[
            _buildSectionTitle('Trending Now'),
            const SizedBox(height: AppConstants.spacingLarge),
            HorizontalMovieList(movies: state.cachedTrending!),
            const SizedBox(height: AppConstants.spacingXXXXLarge),
          ],
          if (state.cachedNowPlaying?.isNotEmpty ?? false) ...[
            _buildSectionTitle('Now Playing'),
            const SizedBox(height: AppConstants.spacingLarge),
            HorizontalMovieList(movies: state.cachedNowPlaying!),
            const SizedBox(height: AppConstants.spacingXXXXLarge),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: AppConstants.fontSizeXXLarge,
        fontWeight: FontWeight.bold,
      ),
    ).animate().fadeIn(duration: AppConstants.animationDelayXLongMs.ms).slideX(begin: -0.2, end: 0);
  }

  Widget _buildOfflineBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme.primaryAccent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        children: [
          Icon(Icons.cloud_off, color: Colors.white, size: AppConstants.iconSizeDefault),
          SizedBox(width: AppConstants.spacingMedium),
          Expanded(
            child: Text(
              'Offline - Showing cached content',
              style: TextStyle(color: Colors.white, fontSize: AppConstants.fontSizeDefault),
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: -0.2, end: 0);
  }
}
