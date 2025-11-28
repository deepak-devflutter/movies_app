import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/theme/app_theme.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 24 : 48),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'What We\'re Building',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isMobile ? 36 : 48,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn().slideX(begin: -0.2, end: 0),
                const SizedBox(height: 32),
                _buildCard(
                  icon: Icons.movie_creation,
                  title: 'Our Vision',
                  description:
                      'Movies is a next-generation social movies platform where users share, discover, and explore film and television production. We believe in the power of storytelling and the magic of cinema.',
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 24),
                _buildCard(
                  icon: Icons.groups,
                  title: 'Community First',
                  description:
                      'We\'re building a community of film enthusiasts, critics, and casual viewers who want to connect over their love of movies. Share your thoughts, discover hidden gems, and connect with fellow cinephiles.',
                ).animate().fadeIn(delay: 400.ms),
                const SizedBox(height: 24),
                _buildCard(
                  icon: Icons.lightbulb,
                  title: 'Innovation',
                  description:
                      'Using cutting-edge technology, we\'re creating an experience that\'s fast, beautiful, and works everywhere. From web to mobile, we\'re making movie discovery seamless and enjoyable.',
                ).animate().fadeIn(delay: 600.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.primaryAccent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  description,
                  style: const TextStyle(
                    color: AppTheme.primaryLight,
                    fontSize: 16,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
