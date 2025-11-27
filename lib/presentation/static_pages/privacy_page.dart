import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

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
                  'Privacy Policy',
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
                  'Information We Collect',
                  'We collect information you provide directly to us, including when you create an account, bookmark movies, or interact with our platform. This may include your name, email address, and usage preferences.',
                ).animate().fadeIn(delay: 300.ms),
                _buildSection(
                  'How We Use Your Information',
                  'We use the information we collect to provide, maintain, and improve our services, to develop new features, to protect Movies and our users, and to communicate with you about our services.',
                ).animate().fadeIn(delay: 400.ms),
                _buildSection(
                  'Data Storage',
                  'We store your bookmarks and preferences locally on your device using secure storage methods. We are committed to protecting your personal information and implementing appropriate security measures.',
                ).animate().fadeIn(delay: 500.ms),
                _buildSection(
                  'Your Rights',
                  'You have the right to access, update, or delete your personal information at any time. You can manage your preferences within the app or contact us directly for assistance.',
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
