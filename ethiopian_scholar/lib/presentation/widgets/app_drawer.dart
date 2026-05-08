import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'brightpath_logo.dart';

enum UserRole { student, teacher, admin }

class AppDrawer extends StatelessWidget {
  final UserRole role;
  final String currentRoute;

  const AppDrawer({
    super.key,
    required this.role,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).cardTheme.color,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              children: [
                if (role == UserRole.student) ..._buildStudentNav(context),
                if (role == UserRole.teacher) ..._buildTeacherNav(context),
                if (role == UserRole.admin) ..._buildAdminNav(context),
              ],
            ),
          ),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF1B2A5E), const Color(0xFF243980)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.1))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BrightPathLogo(size: 56, showText: false, darkBackground: true),
          const SizedBox(height: 16),
          const Text(
            'BrightPath Academy',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: const Color(0xFFF5A623).withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFF5A623).withOpacity(0.5)),
            ),
            child: Text(
              role.name.toUpperCase(),
              style: const TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: Color(0xFFF5A623),
                letterSpacing: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildStudentNav(BuildContext context) {
    return [
      _buildNavItem(context, Icons.home_outlined, 'Home', '/home'),
      _buildNavItem(context, Icons.menu_book_outlined, 'My Courses', '/courses'),
      _buildNavItem(context, Icons.search_outlined, 'Course Catalog', '/catalog'),
      _buildNavItem(context, Icons.forum_outlined, 'Community Forum', '/community'),
      _buildNavItem(context, Icons.leaderboard_outlined, 'Leaderboard', '/leaderboard'),
      _buildNavItem(context, Icons.person_outline, 'Profile', '/profile'),
    ];
  }

  List<Widget> _buildTeacherNav(BuildContext context) {
    return [
      _buildNavItem(context, Icons.dashboard_outlined, 'Dashboard', '/teacher/dashboard'),
      _buildNavItem(context, Icons.library_books_outlined, 'Curriculum Manager', '/teacher/dashboard'),
      _buildNavItem(context, Icons.analytics_outlined, 'Performance Analytics', '/teacher/analytics'),
      _buildNavItem(context, Icons.people_outline, 'My Students', '/teacher/students'),
      _buildNavItem(context, Icons.settings_outlined, 'Settings', null),
    ];
  }

  List<Widget> _buildAdminNav(BuildContext context) {
    return [
      _buildNavItem(context, Icons.account_tree_outlined, 'Curriculum Manager', '/admin/curriculum'),
      _buildNavItem(context, Icons.auto_awesome_outlined, 'Manage Inspiration', '/admin/inspiration-management'),
      _buildNavItem(context, Icons.people_alt_outlined, 'User Management', null),
      _buildNavItem(context, Icons.bar_chart_outlined, 'Institutional Reports', null),
      _buildNavItem(context, Icons.settings_outlined, 'System Settings', null),
    ];
  }

  Widget _buildNavItem(BuildContext context, IconData icon, String title, String? route) {
    final bool isSelected = currentRoute == route;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ListTile(
        onTap: () {
          if (route != null && !isSelected) {
            Navigator.pop(context); // Close drawer
            Navigator.pushReplacementNamed(context, route);
          }
        },
        leading: Icon(
          icon,
          color: isSelected ? AppColors.primary : Colors.grey,
        ),
        title: Text(
          title,
          style: TextStyle(
          color: isSelected ? AppColors.primary : Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        selected: isSelected,
        selectedTileColor: AppColors.primary.withOpacity(0.05),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Theme.of(context).dividerColor)),
      ),
      child: Column(
        children: [
          ListTile(
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              'Logout',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          const SizedBox(height: 16),
          const Text(
            'v1.0.2 Premium',
            style: TextStyle(fontSize: 10, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
