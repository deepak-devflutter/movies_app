import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show Platform;

import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  bool _showAppStoreButtons = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _checkPlatform();
  }

  void _checkPlatform() {
    if (kIsWeb) {
      try {
        final isDesktop = !Platform.isAndroid && !Platform.isIOS;
        setState(() => _showAppStoreButtons = isDesktop);
      } catch (e) {
        setState(() => _showAppStoreButtons = true);
      }
    }
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return SizedBox(
      height: isMobile ? 500 : 700,
      width: double.infinity,
      child: Stack(
        children: [
          _buildAnimatedBackground(),
          _buildContent(isMobile),
        ],
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _animController,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: const [
                AppTheme.primaryDark,
                AppTheme.primaryDarkAccent,
                AppTheme.primaryAccent,
                AppTheme.primaryDark,
              ],
              stops: [
                0.0,
                _animController.value * 0.5,
                0.5 + _animController.value * 0.5,
                1.0,
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent(bool isMobile) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withValues(alpha: 0.3),
            Colors.black.withValues(alpha:0.7),
          ],
        ),
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 48),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.movie,
                size: isMobile ? 80 : 120,
                color: AppTheme.primaryLightAccent,
              ).animate().scale(duration: 800.ms).fadeIn(),
              const SizedBox(height: 24),
              Text(
                AppConstants.appName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isMobile ? 48 : 72,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.3, end: 0),
              const SizedBox(height: 16),
              Text(
                'Discover. Share. Explore.',
                style: TextStyle(
                  color: AppTheme.primaryLight,
                  fontSize: isMobile ? 20 : 28,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 1,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 400.ms),
              const SizedBox(height: 12),
              Text(
                AppConstants.appTagline,
                style: TextStyle(
                  color: AppTheme.primaryLightAccent,
                  fontSize: isMobile ? 16 : 20,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 600.ms),
              if (_showAppStoreButtons) ...[
                const SizedBox(height: 48),
                _buildStoreButtons(isMobile),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStoreButtons(bool isMobile) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: WrapAlignment.center,
      children: [
        _buildStoreButton(
          'Download on the',
          'App Store',
          Icons.apple,
          () {},
        ),
        _buildStoreButton(
          'GET IT ON',
          'Google Play',
          Icons.play_arrow,
          () {},
        ),
      ],
    ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.3, end: 0);
  }

  Widget _buildStoreButton(
      String prefix, String store, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha:0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.black, size: 32),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  prefix,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  store,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
