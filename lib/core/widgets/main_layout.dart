import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_app/core/constants/app_constants.dart';
import 'package:movies_app/core/constants/route_names.dart';
import '../theme/app_theme.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < AppConstants.mobileBreakpoint;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryDark,
        elevation: 0,
        title: InkWell(
          onTap: () => context.go(RouteNames.home),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.movie, color: AppTheme.primaryLightAccent, size: AppConstants.iconSizeMedium),
              SizedBox(width: AppConstants.spacingSmall),
              Text(
                AppConstants.appName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: AppConstants.fontSizeXLarge,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        actions: [
          if (!isMobile) ...[
            TextButton(
              onPressed: () => context.go(RouteNames.home),
              child: const Text('Home', style: TextStyle(color: Colors.white)),
            ),
            TextButton(
              onPressed: () => context.go(RouteNames.bookmarks),
              child: const Text('Bookmarks',
                  style: TextStyle(color: Colors.white)),
            ),
            TextButton(
              onPressed: () => context.go(RouteNames.about),
              child: const Text('About', style: TextStyle(color: Colors.white)),
            ),
          ],
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () => context.go(RouteNames.search),
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_border, color: Colors.white),
            onPressed: () => context.go(RouteNames.bookmarks),
          ),
        ],
      ),
      drawer: isMobile ? _buildDrawer(context) : null,
      body: Column(
        children: [
          Expanded(child: child),
          // const Footer(),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppTheme.primary,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: AppTheme.primaryDark),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.movie, color: AppTheme.primaryLightAccent, size: AppConstants.iconSizeLarge),
                SizedBox(height: AppConstants.spacingSmall),
                Text(
                  AppConstants.appName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: AppConstants.fontSizeXLarge,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  AppConstants.appTagline,
                  style: TextStyle(color: AppTheme.primaryLight, fontSize: AppConstants.fontSizeSmall),
                ),
              ],
            ),
          ),
          _buildDrawerItem(context, 'Home', Icons.home, RouteNames.home),
          _buildDrawerItem(
              context, 'Bookmarks', Icons.bookmark, RouteNames.bookmarks),
          _buildDrawerItem(context, 'Search', Icons.search, RouteNames.search),
          const Divider(color: AppTheme.primaryLight),
          _buildDrawerItem(context, 'About', Icons.info, RouteNames.about),
          _buildDrawerItem(
              context, 'Privacy', Icons.privacy_tip, RouteNames.privacy),
          _buildDrawerItem(
              context, 'Terms', Icons.description, RouteNames.terms),
          _buildDrawerItem(context, 'Contact', Icons.email, RouteNames.contact),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
      BuildContext context, String title, IconData icon, String route) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: () {
        context.go(route);
        Navigator.pop(context);
      },
    );
  }
}
