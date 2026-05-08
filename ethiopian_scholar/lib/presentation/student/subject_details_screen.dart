import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../domain/models.dart';
import '../../services/course_provider.dart';
import '../widgets/student_bottom_nav.dart';

class SubjectDetailsScreen extends StatelessWidget {
  const SubjectDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments;
    String subjectId;
    
    if (args is Map) {
      subjectId = (args['subject'] as Subject).id;
    } else {
      subjectId = (args as Subject).id;
    }

    return Consumer<CourseProvider>(
      builder: (context, courseProvider, child) {
        Subject subject;
        try {
          subject = courseProvider.allSubjects.firstWhere((s) => s.id == subjectId);
        } catch (e) {
          subject = args is Map ? args['subject'] as Subject : args as Subject;
        }


        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Theme.of(context).brightness == Brightness.light ? Colors.black : Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(subject.name, style: TextStyle(color: Theme.of(context).appBarTheme.titleTextStyle?.color, fontWeight: FontWeight.bold)),
          ),
          extendBodyBehindAppBar: true,
          body: SingleChildScrollView(
            child: Column(
              children: [
                _buildHero(context, subject),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      _buildMomentumCard(context, subject),
                      const SizedBox(height: 32),
                      _buildUnitsSection(context, subject),
                      const SizedBox(height: 32),
                      _buildResourcesSection(context),
                      const SizedBox(height: 48),
                      _buildMasteryCard(context, subject),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHero(BuildContext context, Subject subject) {
    return Container(
      height: 400,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              subject.bannerUrl,
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.2),
                    Colors.black.withOpacity(0.5),
                    Theme.of(context).scaffoldBackgroundColor,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 24,
            right: 24,
            bottom: 40,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: subject.primaryColor.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${subject.stream?.name.toUpperCase() ?? "GENERAL"} • GRADE ${subject.grade}',
                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  subject.name,
                  style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -1),
                ),
                const SizedBox(height: 8),
                Text(
                  subject.description,
                  style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMomentumCard(BuildContext context, Subject subject) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1D1F27),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(Icons.bolt, color: subject.primaryColor),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Course Momentum',
                        style: TextStyle(color: Theme.of(context).textTheme.titleLarge?.color, fontSize: 18, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${(subject.progress * 100).toInt()}%', style: TextStyle(color: subject.primaryColor, fontWeight: FontWeight.bold, fontSize: 20)),
                  const Text('OVERALL PROGRESS', style: TextStyle(color: Colors.grey, fontSize: 8, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: subject.progress,
              minHeight: 8,
              backgroundColor: Colors.white10,
              valueColor: AlwaysStoppedAnimation<Color>(subject.primaryColor),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildDayIndicator('M', true, subject.primaryColor),
              _buildDayIndicator('T', true, subject.primaryColor),
              _buildDayIndicator('W', true, subject.primaryColor),
              _buildDayIndicator('T', true, subject.primaryColor),
              _buildDayIndicator('F', true, subject.primaryColor, isToday: true),
              _buildDayIndicator('S', false, subject.primaryColor),
              _buildDayIndicator('S', false, subject.primaryColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDayIndicator(String day, bool completed, Color color, {bool isToday = false}) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: completed ? color : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: isToday ? color : Colors.white10),
          ),
          child: completed ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
        ),
        const SizedBox(height: 8),
        Text(day, style: TextStyle(color: isToday ? color : Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildUnitsSection(BuildContext context, Subject subject) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Curriculum Units', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
            Text('${subject.units.length} UNITS TOTAL', style: TextStyle(color: subject.primaryColor, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
          ],
        ),
        const SizedBox(height: 20),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: subject.units.length,
          itemBuilder: (context, index) {
            final unit = subject.units[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: _buildUnitCard(context, subject, unit),
            );
          },
        ),

      ],
    );
  }

  Widget _buildUnitCard(BuildContext context, Subject subject, Unit unit) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/unit-overview', arguments: {'subject': subject, 'unit': unit}),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Theme.of(context).dividerColor),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  image: DecorationImage(image: NetworkImage(unit.thumbnailUrl), fit: BoxFit.cover),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 4,
                        decoration: const BoxDecoration(
                          color: Colors.white24,
                        ),
                        child: FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: unit.progress,
                          child: Container(
                            decoration: BoxDecoration(
                              color: subject.primaryColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (unit.progress > 0)
                      Center(
                        child: CircleAvatar(
                          radius: 24,
                          backgroundColor: Colors.black54,
                          child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: 32),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'UNIT ${unit.unitNumber.toString().padLeft(2, '0')}',
                        style: TextStyle(color: subject.primaryColor, fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 1.2),
                      ),
                      Text(
                        '${(unit.progress * 100).toInt()}% COMPLETED',
                        style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                    Text(
                      unit.title,
                      style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color, fontWeight: FontWeight.w700, fontSize: 16, letterSpacing: -0.5),
                    ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.check_circle_outline, color: unit.progress >= 1.0 ? Colors.green : Colors.grey, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        '${unit.lessons.where((l) => l.isCompleted).length}/${unit.lessons.length} Lessons Finished',
                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                      const Spacer(),
                      Icon(Icons.arrow_forward, color: subject.primaryColor, size: 16),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }



  Widget _buildResourcesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Essential Resources', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildResourceItem(context, 'Textbook', 'Digital Core Edition', Icons.menu_book),
        const SizedBox(height: 12),
        _buildResourceItem(context, 'Formula Sheet', 'Key Constants', Icons.functions),
        const SizedBox(height: 12),
        _buildResourceItem(context, 'Lab Guide', 'Experimental Procedures', Icons.science),
      ],
    );
  }

  Widget _buildResourceItem(BuildContext context, String title, String subtitle, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color, fontWeight: FontWeight.bold)),
              Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildMasteryCard(BuildContext context, Subject subject) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [subject.primaryColor, subject.primaryColor.withOpacity(0.8)]),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [
          const Icon(Icons.military_tech, color: Colors.white, size: 48),
          const SizedBox(height: 16),
          const Text('Subject Mastery Assessment', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text(
            'Demonstrate your comprehensive understanding and earn the Scholarly Badge.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/quiz', arguments: {'subject': subject}),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 56),
              backgroundColor: Colors.white,
              foregroundColor: subject.primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text('Take Exam', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ),
        ],
      ),
    );
  }

}
