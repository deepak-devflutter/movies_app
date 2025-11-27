import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/route_names.dart';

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
    final isMobile = screenWidth < AppConstants.mobileBreakpoint;

    return Container(
      color: AppTheme.primaryDark,
      padding: EdgeInsets.all(isMobile ? AppConstants.paddingFooterMobile : AppConstants.paddingFooterDesktop),
      child: Column(
        children: [
          if (!isMobile)
            _buildDesktopFooter(context)
          else
            _buildMobileFooter(context),
          const SizedBox(height: AppConstants.spacingXXLarge),
          _buildSocialIcons(),
          const SizedBox(height: AppConstants.spacingXLarge),
          const Divider(color: AppTheme.primary),
          const SizedBox(height: AppConstants.spacingDefault),
          Text(
            '© ${DateTime.now().year} ${AppConstants.appName}. All rights reserved.',
            style: const TextStyle(
              color: AppTheme.primaryLight,
              fontSize: AppConstants.fontSizeDefault,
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
            _FooterLink('Home', RouteNames.home),
            _FooterLink('Bookmarks', RouteNames.bookmarks),
            _FooterLink('Search', RouteNames.search),
          ],
          context,
        ),
        _buildFooterColumn(
          'Company',
          [
            _FooterLink('About Us', RouteNames.about),
            _FooterLink('Contact', RouteNames.contact),
          ],
          context,
        ),
        _buildFooterColumn(
          'Legal',
          [
            _FooterLink('Privacy Policy', RouteNames.privacy),
            _FooterLink('Terms & Conditions', RouteNames.terms),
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
            _FooterLink('Home', RouteNames.home),
            _FooterLink('Bookmarks', RouteNames.bookmarks),
            _FooterLink('Search', RouteNames.search),
          ],
          context,
        ),
        const SizedBox(height: AppConstants.spacingXLarge),
        _buildFooterColumn(
          'Company',
          [
            _FooterLink('About Us', RouteNames.about),
            _FooterLink('Contact', RouteNames.contact),
          ],
          context,
        ),
        const SizedBox(height: AppConstants.spacingXLarge),
        _buildFooterColumn(
          'Legal',
          [
            _FooterLink('Privacy Policy', RouteNames.privacy),
            _FooterLink('Terms & Conditions', RouteNames.terms),
          ],
          context,
        ),
        const SizedBox(height: AppConstants.spacingXLarge),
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
            fontSize: AppConstants.fontSizeLarge,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppConstants.spacingDefault),
        ...links.map((link) => Padding(
              padding: const EdgeInsets.only(bottom: AppConstants.spacingSmall),
              child: InkWell(
                onTap: () => context.go(link.route),
                child: Text(
                  link.title,
                  style: const TextStyle(
                    color: AppTheme.primaryLight,
                    fontSize: AppConstants.fontSizeDefault,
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
            fontSize: AppConstants.fontSizeLarge,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: AppConstants.spacingDefault),
        Text(
          AppConstants.supportEmail,
          style: TextStyle(
            color: AppTheme.primaryLight,
            fontSize: AppConstants.fontSizeDefault,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialIcons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialIcon(Icons.facebook, AppConstants.twitterUrl),
        const SizedBox(width: AppConstants.spacingXLarge),
        _buildSocialIcon(Icons.camera_alt, AppConstants.instagramUrl),
        const SizedBox(width: AppConstants.spacingXLarge),
        _buildSocialIcon(Icons.web, AppConstants.linkedinUrl),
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
        child: Icon(icon, color: Colors.white, size: AppConstants.iconSizeDefault),
      ),
    );
  }
}

class _FooterLink {
  final String title;
  final String route;

  _FooterLink(this.title, this.route);
}
