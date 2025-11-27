import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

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
                  'Terms & Conditions',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isMobile ? 36 : 48,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn().slideX(begin: -0.2, end: 0),
                const SizedBox(height: 16),
                Text(
                  'Last updated: ${DateTime.now().year}',
                  style: const TextStyle(
                    color: AppTheme.primaryLight,
                    fontSize: 14,
                  ),
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 32),
                _buildSection(
                  'Acceptance of Terms',
                  'By accessing and using Movies, you accept and agree to be bound by these Terms and Conditions. If you disagree with any part of these terms, you may not access the service.',
                ).animate().fadeIn(delay: 300.ms),
                _buildSection(
                  'Use License',
                  'Permission is granted to temporarily use Movies for personal, non-commercial purposes. This license does not include any resale or commercial use of Movies or its contents.',
                ).animate().fadeIn(delay: 400.ms),
                _buildSection(
                  'User Content',
                  'Users are responsible for the content they bookmark and share. You retain all rights to your content, but grant Movies a license to use, display, and distribute it within the platform.',
                ).animate().fadeIn(delay: 500.ms),
                _buildSection(
                  'Limitation of Liability',
                  'Movies shall not be liable for any indirect, incidental, special, consequential or punitive damages resulting from your use or inability to use the service.',
                ).animate().fadeIn(delay: 600.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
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
            content,
            style: const TextStyle(
              color: AppTheme.primaryLight,
              fontSize: 16,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
