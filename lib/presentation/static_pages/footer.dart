import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      color: AppTheme.primaryDark,
      padding: EdgeInsets.all(isMobile ? 24 : 48),
      child: Column(
        children: [
          if (!isMobile)
            _buildDesktopFooter(context)
          else
            _buildMobileFooter(context),
          const SizedBox(height: 32),
          _buildSocialIcons(),
          const SizedBox(height: 24),
          const Divider(color: AppTheme.primary),
          const SizedBox(height: 16),
          Text(
            '© ${DateTime.now().year} Movies. All rights reserved.',
            style: const TextStyle(
              color: AppTheme.primaryLight,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopFooter(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFooterColumn(
          'Explore',
          [
            _FooterLink('Home', '/'),
            _FooterLink('Bookmarks', '/bookmarks'),
            _FooterLink('Search', '/search'),
          ],
          context,
        ),
        _buildFooterColumn(
          'Company',
          [
            _FooterLink('About Us', '/about'),
            _FooterLink('Contact', '/contact'),
          ],
          context,
        ),
        _buildFooterColumn(
          'Legal',
          [
            _FooterLink('Privacy Policy', '/privacy'),
            _FooterLink('Terms & Conditions', '/terms'),
          ],
          context,
        ),
        _buildContactColumn(),
      ],
    );
  }

  Widget _buildMobileFooter(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFooterColumn(
          'Explore',
          [
            _FooterLink('Home', '/'),
            _FooterLink('Bookmarks', '/bookmarks'),
            _FooterLink('Search', '/search'),
          ],
          context,
        ),
        const SizedBox(height: 24),
        _buildFooterColumn(
          'Company',
          [
            _FooterLink('About Us', '/about'),
            _FooterLink('Contact', '/contact'),
          ],
          context,
        ),
        const SizedBox(height: 24),
        _buildFooterColumn(
          'Legal',
          [
            _FooterLink('Privacy Policy', '/privacy'),
            _FooterLink('Terms & Conditions', '/terms'),
          ],
          context,
        ),
        const SizedBox(height: 24),
        _buildContactColumn(),
      ],
    );
  }

  Widget _buildFooterColumn(
      String title, List<_FooterLink> links, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ...links.map((link) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () => context.go(link.route),
                child: Text(
                  link.title,
                  style: const TextStyle(
                    color: AppTheme.primaryLight,
                    fontSize: 14,
                  ),
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildContactColumn() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 16),
        Text(
          AppConstants.supportEmail,
          style: TextStyle(
            color: AppTheme.primaryLight,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialIcons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialIcon(Icons.facebook, 'https://instagram.com'),
        const SizedBox(width: 24),
        _buildSocialIcon(Icons.camera_alt, 'https://instagram.com'),
        const SizedBox(width: 24),
        _buildSocialIcon(Icons.web, 'https://twitter.com'),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon, String url) {
    return InkWell(
      onTap: () => _launchUrl(url),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: AppTheme.primary,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }
}

class _FooterLink {
  final String title;
  final String route;

  _FooterLink(this.title, this.route);
}
