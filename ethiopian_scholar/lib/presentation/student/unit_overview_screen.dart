import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../domain/models.dart';
import '../../services/course_provider.dart';
import '../../services/user_provider.dart';
import '../widgets/student_bottom_nav.dart';

// ─── Screen ─────────────────────────────────────────────────────────────────

class UnitOverviewScreen extends StatelessWidget {
  const UnitOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments;
    if (args == null || args is! Map<String, dynamic>) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final String subjectId = (args['subject'] as Subject).id;
    final String unitId = (args['unit'] as Unit).id;

    return Consumer<CourseProvider>(
      builder: (context, courseProvider, child) {
        Subject? subject;
        Unit? unit;
        
        try {
          subject = courseProvider.allSubjects.firstWhere((s) => s.id == subjectId);
          unit = subject.units.firstWhere((u) => u.id == unitId);
        } catch (e) {
          // Fallback to arguments if not found in current provider state
          subject = args['subject'] as Subject;
          unit = args['unit'] as Unit;
        }


        if (subject == null || unit == null) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        // Non-nullable locals for safe use in closures
        final Subject s = subject;
        final Unit u = unit;

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: Column(
            children: [
              _TopBar(unitTitle: u.title, grade: s.grade),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroBentoGrid(subject: s, unit: u),
                      const SizedBox(height: 28),
                      _SectionHeader(totalUnits: s.units.length),
                      const SizedBox(height: 16),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.82,
                        ),
                        itemCount: u.lessons.length,
                        itemBuilder: (context, index) {
                          return _LessonCard(subject: s, unit: u, lesson: u.lessons[index]);
                        },
                      ),
                      const SizedBox(height: 28),
                      const _EssentialResources(),
                      const SizedBox(height: 16),
                      _MasteryAssessmentCard(subject: s, unit: u),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );

      },
    );
  }


}

// ─── Top App Bar ─────────────────────────────────────────────────────────────

class _TopBar extends StatelessWidget {
  final String unitTitle;
  final int grade;
  const _TopBar({required this.unitTitle, required this.grade});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        border: Border(bottom: BorderSide(color: Theme.of(context).dividerColor)),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withOpacity(0.05), blurRadius: 30, offset: const Offset(0, 10)),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(8),
                child: const Icon(Icons.arrow_back, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  unitTitle,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Theme.of(context).textTheme.titleLarge?.color),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Grade $grade',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Hero Bento Grid ─────────────────────────────────────────────────────────

class _HeroBentoGrid extends StatelessWidget {
  final Subject subject;
  final Unit unit;
  const _HeroBentoGrid({required this.subject, required this.unit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _UnitHeroCard(subject: subject, unit: unit),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _StreakCard()),
            const SizedBox(width: 12),
            Expanded(child: _ResumeCard()),
          ],
        ),
      ],
    );
  }
}

class _UnitHeroCard extends StatelessWidget {
  final Subject subject;
  final Unit unit;
  const _UnitHeroCard({required this.subject, required this.unit});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Theme.of(context).dividerColor),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.08), blurRadius: 30, offset: const Offset(0, 10))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: subject.primaryColor.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${subject.name.toUpperCase()} • UNIT ${unit.unitNumber}',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: subject.primaryColor, letterSpacing: 1.5),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  unit.title,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Theme.of(context).textTheme.headlineMedium?.color, letterSpacing: -0.5),
                ),
                const SizedBox(height: 8),
                Text(
                  unit.description.isNotEmpty
                      ? unit.description
                      : 'Master the principles of ${unit.title} in Grade ${subject.grade} ${subject.name}.',
                  style: TextStyle(fontSize: 13, color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7), height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          _CircularProgress(progress: unit.progress, label: '${(unit.progress * 100).toInt()}%'),
        ],
      ),
    );
  }
}

class _CircularProgress extends StatelessWidget {
  final double progress;
  final String label;
  const _CircularProgress({required this.progress, required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 88,
      height: 88,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 88,
            height: 88,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 8,
              backgroundColor: Theme.of(context).dividerColor,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              strokeCap: StrokeCap.round,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.primary),
              ),
              Text(
                'COMPLETE',
                style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7), letterSpacing: 0.8),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StreakCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).dividerColor),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.06), blurRadius: 20)],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('DAILY STREAK', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7), letterSpacing: 1.2)),
                const SizedBox(height: 4),
                Text('12 Days', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Theme.of(context).textTheme.headlineMedium?.color)),
              ],
            ),
          ),
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(color: Color(0xFFFFDDB8), shape: BoxShape.circle),
            child: const Icon(Icons.local_fire_department, color: Color(0xFF784B00), size: 24),
          ),
        ],
      ),
    );
  }
}

class _ResumeCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('EST. TIME TO FINISH', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white70, letterSpacing: 1.2)),
          const SizedBox(height: 4),
          const Text('4.5 Hours', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.play_arrow, size: 16),
              label: const Text('Resume', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).brightness == Brightness.light ? Colors.white : Theme.of(context).primaryColor,
                foregroundColor: Theme.of(context).brightness == Brightness.light ? AppColors.primary : Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Lesson Section Header ───────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final int totalUnits;
  const _SectionHeader({required this.totalUnits});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Lesson Modules', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        Text('$totalUnits Units Total', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.primary)),
      ],
    );
  }
}

// ─── Lesson Card ─────────────────────────────────────────────────────────────

class _LessonCard extends StatelessWidget {
  final Subject subject;
  final Unit unit;
  final Lesson lesson;
  const _LessonCard({required this.subject, required this.unit, required this.lesson});

  @override
  Widget build(BuildContext context) {
    final bool isCompleted = lesson.isCompleted;

    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/lesson', arguments: {'subject': subject, 'unit': unit, 'lesson': lesson}),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).dividerColor,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 10,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Stack(
                  children: [
                    Image.network(
                      'https://images.unsplash.com/photo-1635070041078-e363dbe005cb',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Center(
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: Theme.of(context).cardTheme.color?.withOpacity(0.7),
                        child: Icon(Icons.play_arrow_rounded, color: subject.primaryColor, size: 24),
                      ),
                    ),
                    if (isCompleted)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 3,
                          color: Colors.black26,
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: 1.0,
                            child: Container(color: const Color(0xFF4EDEA3)),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isCompleted ? 'COMPLETED' : 'LESSON',
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.w900,
                      color: isCompleted ? const Color(0xFF006C49) : subject.primaryColor,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    lesson.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      height: 1.2,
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

// ─── Essential Resources ─────────────────────────────────────────────────────

class _EssentialResources extends StatelessWidget {
  const _EssentialResources();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Theme.of(context).dividerColor),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.05), blurRadius: 20)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Essential Resources', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          _ResourceRow(label: 'Formula Sheet.pdf', icon: Icons.picture_as_pdf, iconBg: const Color(0xFFFFEBEE), iconColor: const Color(0xFFEF5350)),
          _ResourceRow(label: 'Virtual Lab Simulation', icon: Icons.science, iconBg: const Color(0xFFE8F5E9), iconColor: const Color(0xFF43A047)),
        ],
      ),
    );
  }
}

class _ResourceRow extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  const _ResourceRow({required this.label, required this.icon, required this.iconBg, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7))),
            ),
            Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}

// ─── Mastery Assessment Card ─────────────────────────────────────────────────

class _MasteryAssessmentCard extends StatelessWidget {
  final Subject subject;
  final Unit unit;
  const _MasteryAssessmentCard({required this.subject, required this.unit});

  @override
  Widget build(BuildContext context) {
    final double progress = unit.progress;
    final bool isUnlocked = progress >= 1.0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF213145), Color(0xFF0B1C30)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 24, offset: const Offset(0, 12))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.workspace_premium, color: Color(0xFFFFB95F), size: 20),
              const SizedBox(width: 8),
              const Text('FINAL CHALLENGE', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFFD3E4FE), letterSpacing: 2.0)),
            ],
          ),
          const SizedBox(height: 10),
          const Text('Unit Mastery Exam', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
          const SizedBox(height: 6),
          const Text(
            'Complete all lessons to unlock the Unit Certification exam.',
            style: TextStyle(fontSize: 13, color: Color(0xFFD3E4FE), height: 1.5),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Status: ${isUnlocked ? "Unlocked" : "Locked"}', style: const TextStyle(fontSize: 12, color: Color(0xFFD3E4FE))),
              const Text('Requirement: 100%', style: TextStyle(fontSize: 12, color: Color(0xFFD3E4FE))),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Theme.of(context).dividerColor.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: isUnlocked ? () {
                Navigator.pushNamed(context, '/quiz', arguments: {
                  'subject': subject,
                  'unit': unit,
                });
              } : null,
              icon: Icon(isUnlocked ? Icons.play_arrow : Icons.lock, size: 16),
              label: Text(isUnlocked ? 'Start Final Exam' : 'Unlock at 100% Completion', style: const TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: isUnlocked ? AppColors.primary : Theme.of(context).dividerColor.withOpacity(0.2),
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.white38,
                disabledForegroundColor: Colors.white38,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

