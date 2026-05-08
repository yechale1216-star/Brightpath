import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'presentation/auth/login_screen.dart';
import 'presentation/auth/signup_screen.dart';
import 'presentation/onboarding/grade_selection_screen.dart';
import 'presentation/onboarding/stream_selection_screen.dart';
import 'presentation/student/home_screen.dart';
import 'presentation/student/course_catalog_screen.dart';
import 'presentation/student/lesson_view_screen.dart';
import 'presentation/student/leaderboard_screen.dart';
import 'presentation/student/profile_screen.dart';
import 'presentation/student/my_courses_screen.dart';
import 'presentation/student/quiz_screen.dart';
import 'presentation/admin/curriculum_screen.dart';
import 'presentation/teacher/analytics_screen.dart';
import 'presentation/admin/curriculum_details_screen.dart';
import 'presentation/student/exam_results_screen.dart';
import 'presentation/student/subject_details_screen.dart';
import 'presentation/student/unit_overview_screen.dart';
import 'presentation/student/settings_screen.dart';
import 'presentation/student/community_screen.dart';
import 'presentation/student/notifications_screen.dart';
import 'presentation/admin/dashboard_screen.dart';
import 'presentation/teacher/teacher_students_screen.dart';
import 'presentation/admin/unit_management_screen.dart';
import 'presentation/teacher/teacher_dashboard_screen.dart';
import 'presentation/admin/lesson_management_screen.dart';
import 'presentation/admin/lesson_editor_screen.dart';
import 'presentation/admin/exam_editor_screen.dart';
import 'presentation/admin/inspiration_management_screen.dart';
import 'presentation/admin/inspiration_editor_screen.dart';
import 'package:provider/provider.dart';
import 'services/user_provider.dart';
import 'services/course_provider.dart';
import 'services/gamification_provider.dart';
import 'services/inspiration_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => CourseProvider()),
        ChangeNotifierProvider(create: (_) => GamificationProvider()),
        ChangeNotifierProvider(create: (_) => InspirationProvider()),
      ],
      child: const EthiopianScholarApp(),
    ),
  );
}

class EthiopianScholarApp extends StatelessWidget {
  const EthiopianScholarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        return MaterialApp(
          title: 'BrightPath Academy',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: userProvider.themeMode,
          debugShowCheckedModeBanner: false,
          initialRoute: '/login',
          routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/onboarding/grade': (context) => const OnboardingGradeScreen(),
        '/onboarding/stream': (context) => const OnboardingStreamScreen(),
        '/home': (context) => const StudentHomeScreen(),
        '/courses': (context) => const MyCoursesScreen(),
        '/catalog': (context) => const CourseCatalogScreen(),
        '/lesson': (context) => const LessonViewScreen(),
        '/quiz': (context) => const QuizScreen(),
        '/exam-results': (context) => const ExamResultsScreen(),
        '/subject-details': (context) => const SubjectDetailsScreen(),
        '/leaderboard': (context) => const LeaderboardScreen(),
        '/profile': (context) => const StudentProfileScreen(),
        '/admin/curriculum': (context) => const AdminCurriculumScreen(),
        '/admin/curriculum-details': (context) => const CurriculumDetailsScreen(),
        '/teacher/analytics': (context) => const TeacherAnalyticsScreen(),
        '/unit-overview': (context) => const UnitOverviewScreen(),
        '/admin/dashboard': (context) => const AdminDashboardScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/community': (context) => const CommunityScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/admin/unit-management': (context) => const UnitManagementScreen(),
        '/teacher/dashboard': (context) => const TeacherDashboardScreen(),
        '/teacher/students': (context) => const TeacherStudentsScreen(),
        '/admin/lesson-management': (context) => const LessonManagementScreen(),
        '/admin/lesson-editor': (context) => const LessonEditorScreen(),
        '/admin/exam-editor': (context) => const ExamEditorScreen(),
        '/admin/inspiration-management': (context) => const InspirationManagementScreen(),
        '/admin/inspiration-editor': (context) => const InspirationEditorScreen(),
      },
    );
  },
);
}
}
