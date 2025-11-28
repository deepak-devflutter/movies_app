import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/di/injection.dart';
import '../bloc/details_bloc.dart';
import '../../widgets/error_view.dart';

class MovieDetailsPage extends StatelessWidget {
  final String movieId;

  const MovieDetailsPage({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<DetailsBloc>()..add(LoadMovieDetails(int.parse(movieId))),
      child: BlocBuilder<DetailsBloc, DetailsState>(
        builder: (context, state) {
          if (state is DetailsLoading) {
            return const Center(
              child:
                  CircularProgressIndicator(color: AppTheme.primaryLightAccent),
            );
          } else if (state is DetailsLoaded) {
            return _buildDetailsContent(context, state);
          } else if (state is DetailsError) {
            return ErrorView(
              message: state.message,
              onRetry: () => context.read<DetailsBloc>().add(
                    LoadMovieDetails(int.parse(movieId)),
                  ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildDetailsContent(BuildContext context, DetailsLoaded state) {
    final movie = state.movie;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < AppConstants.mobileBreakpoint;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeroSection(movie, isMobile),
          Padding(
            padding: EdgeInsets.all(isMobile ? AppConstants.paddingMobile : AppConstants.paddingDesktop),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTitle(movie),
                const SizedBox(height: AppConstants.spacingDefault),
                _buildMetadata(movie),
                const SizedBox(height: AppConstants.spacingXLarge),
                if (movie.genres != null) ...[
                  _buildGenres(movie),
                  const SizedBox(height: AppConstants.spacingXLarge),
                ],
                if (movie.tagline?.isNotEmpty ?? false) ...[
                  _buildTagline(movie),
                  const SizedBox(height: AppConstants.spacingXLarge),
                ],
                _buildDescription(movie),
                const SizedBox(height: AppConstants.spacingXXLarge),
                _buildActionButtons(context, movie, state.isBookmarked),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection(dynamic movie, bool isMobile) {
    return Hero(
      tag: 'movie_${movie.id}',
      child: SizedBox(
        height: isMobile ? AppConstants.movieBackdropHeightMobile : AppConstants.movieBackdropHeightDesktop,
        width: double.infinity,
        child: CachedNetworkImage(
          imageUrl: movie.backdropUrl,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(color: AppTheme.primary),
          errorWidget: (context, url, error) => Container(
            color: AppTheme.primary,
            child: const Icon(Icons.movie,
                size: AppConstants.iconSizeXLarge, color: AppTheme.primaryLight),
          ),
          imageBuilder: (context, imageProvider) => Container(
            decoration: BoxDecoration(
              image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppTheme.primaryDark.withValues(alpha: 0.7),
                    AppTheme.primaryDark,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 800.ms);
  }

  Widget _buildTitle(dynamic movie) {
    return Text(
      movie.title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: AppConstants.fontSizeXXXXLarge,
        fontWeight: FontWeight.bold,
      ),
    ).animate().fadeIn(delay: AppConstants.animationDelayShortMs.ms).slideY(begin: 0.3, end: 0);
  }

  Widget _buildMetadata(dynamic movie) {
    return Wrap(
      spacing: AppConstants.spacingDefault,
      runSpacing: AppConstants.spacingSmall,
      children: [
        _buildMetadataChip(Icons.calendar_today, movie.releaseYear.toString()),
        _buildMetadataChip(Icons.star, movie.formattedRating),
        if (movie.runtime != null)
          _buildMetadataChip(Icons.access_time, '${movie.runtime} min'),
      ],
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _buildMetadataChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppTheme.primaryLightAccent, size: AppConstants.iconSizeSmall),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: AppConstants.fontSizeDefault),
          ),
        ],
      ),
    );
  }

  Widget _buildTagline(dynamic movie) {
    return Text(
      '"${movie.tagline}"',
      style: const TextStyle(
        color: AppTheme.primaryLight,
        fontSize: AppConstants.fontSizeLarge,
        fontStyle: FontStyle.italic,
      ),
    ).animate().fadeIn(delay: AppConstants.animationDelayMediumMs.ms);
  }

  Widget _buildGenres(dynamic movie) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: movie.genres!.map<Widget>((genre) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppTheme.primaryAccent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            genre,
            style: const TextStyle(color: Colors.white, fontSize: AppConstants.fontSizeDefault),
          ),
        );
      }).toList(),
    ).animate().fadeIn(delay: 400.ms);
  }

  Widget _buildDescription(dynamic movie) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Overview',
          style: TextStyle(
            color: Colors.white,
            fontSize: AppConstants.fontSizeXLarge,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppConstants.spacingMedium),
        Text(
          movie.overview,
          style: const TextStyle(
            color: AppTheme.primaryLight,
            fontSize: AppConstants.fontSizeMedium,
            height: 1.6,
          ),
        ),
      ],
    ).animate().fadeIn(delay: AppConstants.animationDelayLongMs.ms);
  }

  Widget _buildActionButtons(
      BuildContext context, dynamic movie, bool isBookmarked) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              context.read<DetailsBloc>().add(ToggleMovieBookmark(movie));
            },
            icon: Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_border),
            label: Text(isBookmarked ? 'Bookmarked' : 'Bookmark'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppConstants.spacingDefault),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              Share.share(
                  subject: AppConstants.appName,
                  AppConstants.getMovieShareText(movie.title, movie.id));
            },
            icon: const Icon(Icons.share),
            label: const Text('Share'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: AppTheme.primaryLight),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    ).animate().fadeIn(delay: AppConstants.animationDelayXLongMs.ms).slideY(begin: 0.3, end: 0);
  }
}
