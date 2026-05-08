import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../services/user_provider.dart';
import '../../services/course_provider.dart';
import '../../services/gamification_provider.dart';
import '../../services/inspiration_provider.dart';
import '../widgets/app_drawer.dart';
import '../widgets/student_bottom_nav.dart';
import '../widgets/inspiration_slider.dart';

class StudentHomeScreen extends StatefulWidget {
  const StudentHomeScreen({super.key});

  @override
  State<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentHomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = Provider.of<UserProvider>(context, listen: false);
      Provider.of<CourseProvider>(
        context,
        listen: false,
      ).loadSubjects(user.grade, user.stream);
      Provider.of<InspirationProvider>(
        context,
        listen: false,
      ).loadSlides();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<UserProvider, CourseProvider, GamificationProvider>(
      builder:
          (context, userProvider, courseProvider, gamificationProvider, child) {
            return Scaffold(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              drawer: const AppDrawer(
                role: UserRole.student,
                currentRoute: '/home',
              ),
              appBar: AppBar(
                backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
                elevation: 0,
                title: Text(
                  'BrightPath',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w900,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                leading: Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu, color: AppColors.primary),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(
                      Icons.notifications_none,
                      color: AppColors.primary,
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/notifications');
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, '/profile');
                      },
                      child: CircleAvatar(
                        radius: 20,
                        backgroundImage: const NetworkImage(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuBSBsiDkBi78nYd-HrlHbYH2Caf_MElcE0MmjS1NgsjUcUlBTYXjn9M-X7NRnRkXIblS5t2LZUBq-xoC2gwmQJ_uHOqLCGKCyRevry9KNhTMKqNN7nykXQ6tISFFE1oZRi59zpBoi1dy6amigIhKsTYtb4RApvzIzep1610xa6LtxIK18-Pzwqyyo7Mni5bzIKGKkln6uCKcBPcd3CBEprtxLZSVQ6QIVwqIK8nAbjnl5ebsWXW29p6MaE4el8RkcRJpYb7pJ9PskAT',
                        ),
                        backgroundColor: AppColors.primaryContainer.withOpacity(
                          0.1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              body: courseProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildWelcomeHeader(
                            context,
                            userProvider.name,
                            gamificationProvider,
                          ),
                          const SizedBox(height: 24),
                          const InspirationSlider(),
                          const SizedBox(height: 32),
                          _buildProgressSection(
                            context,
                            courseProvider.overallProgress,
                            gamificationProvider,
                          ),
                          const SizedBox(height: 48),
                          _buildRecommendedSection(
                            context,
                            courseProvider.enrolledSubjects,
                          ),
                        ],
                      ),
                    ),
              bottomNavigationBar: const StudentBottomNav(currentIndex: 0),
              floatingActionButton: FloatingActionButton(
                onPressed: () {},
                backgroundColor: AppColors.primary,
                child: const Icon(Icons.auto_awesome, color: Colors.white),
              ),
            );
          },
    );
  }

  Widget _buildWelcomeHeader(
    BuildContext context,
    String name,
    GamificationProvider gamification,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'LEVEL ${gamification.level}',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.tertiary,
                fontWeight: FontWeight.bold,
                letterSpacing: 2.0,
              ),
            ),
            Text(
              name.toUpperCase(),
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.06),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFDDB8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.local_fire_department,
                  color: Color(0xFF2A1700),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Streak', style: Theme.of(context).textTheme.bodySmall),
                  Text(
                    '${gamification.streak} Days 🔥',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }



  Widget _buildProgressSection(
    BuildContext context,
    double progress,
    GamificationProvider gamification,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.modernBorder.withOpacity(Theme.of(context).brightness == Brightness.dark ? 0.1 : 1.0)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Progress', style: Theme.of(context).textTheme.titleLarge),
              const Icon(Icons.insights, color: AppColors.primary),
            ],
          ),
          const SizedBox(height: 24),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Curriculum Completion',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    '${(progress * 100).toInt()}%',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 12,
                  backgroundColor: const Color(0xFFE5EEFF),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF4EDEA3),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedSection(BuildContext context, List enrolledSubjects) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recommended for You',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'Browse All',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 240,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: enrolledSubjects.length,
            itemBuilder: (context, index) {
              final subject = enrolledSubjects[index];
              return _buildCourseCard(context, subject);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCourseCard(BuildContext context, dynamic subject) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        '/subject-details',
        arguments: {'subject': subject},
      ),

      child: Container(
        width: 280,
        margin: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.modernBorder.withOpacity(Theme.of(context).brightness == Brightness.dark ? 0.1 : 1.0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              child: Image.network(
                subject.bannerUrl,
                height: 140,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GRADE ${subject.grade}',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subject.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: subject.progress,
                      minHeight: 4,
                      backgroundColor: Theme.of(context).dividerColor,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        subject.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
