import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../widgets/app_drawer.dart';
import '../widgets/student_bottom_nav.dart';
import '../../services/user_provider.dart';
import '../../domain/models.dart';

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          drawer: const AppDrawer(role: UserRole.student, currentRoute: '/profile'),
          appBar: AppBar(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            elevation: 0,
            leading: Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: AppColors.primary),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
            title: Text(
              'Student Profile',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings, color: Colors.grey),
                onPressed: () {
                  Navigator.pushNamed(context, '/settings');
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                _buildHeroProfile(context, userProvider),
                const SizedBox(height: 24),
                _buildStatsGrid(),
                const SizedBox(height: 24),
                _buildLearningActivity(),
                const SizedBox(height: 24),
                _buildAchievements(context),
                const SizedBox(height: 24),
                _buildPersonalInfo(context, userProvider),
                const SizedBox(height: 24),
                _buildPremiumCard(),
                const SizedBox(height: 32),
                _buildLogoutButton(context),
                const SizedBox(height: 48),
              ],
            ),
          ),
          bottomNavigationBar: const StudentBottomNav(currentIndex: 3),
        );
      },
    );
  }


  Widget _buildHeroProfile(BuildContext context, UserProvider user) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  image: const DecorationImage(
                    image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuBSBsiDkBi78nYd-HrlHbYH2Caf_MElcE0MmjS1NgsjUcUlBTYXjn9M-X7NRnRkXIblS5t2LZUBq-xoC2gwmQJ_uHOqLCGKCyRevry9KNhTMKqNN7nykXQ6tISFFE1oZRi59zpBoi1dy6amigIhKsTYtb4RApvzIzep1610xa6LtxIK18-Pzwqyyo7Mni5bzIKGKkln6uCKcBPcd3CBEprtxLZSVQ6QIVwqIK8nAbjnl5ebsWXW29p6MaE4el8RkcRJpYb7pJ9PskAT'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: -4,
                right: -4,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle, border: Border.all(color: AppColors.primaryContainer, width: 2)),
                  child: const Icon(Icons.edit, color: Colors.white, size: 14),
                ),
              ),
            ],
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.name, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildHeroBadge('Grade ${user.grade}'),
                    if (user.grade >= 11) ...[
                      const SizedBox(width: 8),
                      _buildHeroBadge(user.stream == StreamType.natural ? 'Natural Science' : 'Social Science'),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: const [
                    Icon(Icons.verified, color: AppColors.tertiary, size: 14),
                    SizedBox(width: 4),
                    Text('SCHOLAR TECH VERIFIED', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
      child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard('Total Points', '2,450', Icons.stars, AppColors.primary),
        _buildStatCard('Courses Active', '12', Icons.auto_stories, AppColors.secondary),
        _buildStatCard('Global Rank', '#14', Icons.leaderboard, AppColors.tertiary),
        _buildStatCard('Day Streak', '7', Icons.local_fire_department, Colors.red),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(24), border: Border.all(color: Theme.of(context).dividerColor)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildLearningActivity() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(24), border: Border.all(color: Theme.of(context).dividerColor)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Learning Activity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Text('Last 30 Days', style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(30, (index) {
              return Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: index % 5 == 0 ? Colors.grey.shade100 : AppColors.primary.withOpacity(0.1 * (index % 10)),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievements(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Achievements', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextButton(onPressed: () {}, child: const Text('See All')),
          ],
        ),
        SizedBox(
          height: 140,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildAchievementCard('Mechanics Master', 'Physics Grade 11', Icons.engineering, AppColors.primary),
              _buildAchievementCard('Speed Demon', '50 Quizzes Finished', Icons.bolt, AppColors.secondary),
              _buildAchievementCard('7 Day Streak', 'No missed days', Icons.local_fire_department, Colors.red),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementCard(String title, String sub, IconData icon, Color color) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(24), border: Border.all(color: Theme.of(context).dividerColor)),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.center),
          Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 10), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildPersonalInfo(BuildContext context, UserProvider user) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(24), border: Border.all(color: Theme.of(context).dividerColor)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Personal Info', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          _buildInfoField('Full Name', user.name),
          const SizedBox(height: 16),
          _buildEditableField(context, 'Academic Grade', 'Grade ${user.grade}', () => _showGradePicker(context, user)),
          if (user.grade >= 11) ...[
            const SizedBox(height: 16),
            _buildEditableField(
              context,
              'Selected Stream',
              user.stream == StreamType.natural ? 'Natural Science' : 'Social Science',
              () => _showStreamPicker(context, user),
            ),
          ],
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile saved successfully!')));
            },
            style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 48), backgroundColor: AppColors.primary),
            child: const Text('Save Profile Changes', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2)),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(12)),
          child: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildEditableField(BuildContext context, String label, String value, VoidCallback onTap) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2)),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(color: Theme.of(context).brightness == Brightness.light ? AppColors.background : Colors.black12, borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
                const Icon(Icons.edit, size: 16, color: AppColors.primary),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showGradePicker(BuildContext context, UserProvider user) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Change Your Grade', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              ...[9, 10, 11, 12].map((g) => ListTile(
                    title: Text('Grade $g'),
                    trailing: user.grade == g ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
                    onTap: () {
                      user.setGrade(g);
                      Navigator.pop(context);
                      if (g >= 11) {
                        _showStreamPicker(context, user);
                      }
                    },
                  )),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  void _showStreamPicker(BuildContext context, UserProvider user) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Select Your Stream', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Mandatory for Grade 11 & 12', style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 24),
              ListTile(
                leading: const Icon(Icons.science, color: AppColors.primary),
                title: const Text('Natural Science'),
                trailing: user.stream == StreamType.natural ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
                onTap: () {
                  user.setStream(StreamType.natural);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.public, color: AppColors.primary),
                title: const Text('Social Science'),
                trailing: user.stream == StreamType.social ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
                onTap: () {
                  user.setStream(StreamType.social);
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPremiumCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [AppColors.tertiary.withOpacity(0.1), Colors.orange.shade50]),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.orange.shade100),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: const Icon(Icons.military_tech, color: AppColors.tertiary, size: 32),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Go Premium', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const Text('Unlock exclusive mock exams and tutor support.', style: TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 8),
                TextButton(onPressed: () {}, child: const Text('Upgrade Now →', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.tertiary))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        backgroundColor: Colors.red.shade50,
        foregroundColor: Colors.red,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.red.shade100),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.logout, size: 20),
          SizedBox(width: 12),
          Text('Logout From Account', style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

