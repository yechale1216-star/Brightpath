import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../domain/models.dart';
import '../widgets/student_bottom_nav.dart';

class ExamResultsScreen extends StatelessWidget {
  const ExamResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    
    if (args == null || (args['unit'] == null && args['subject'] == null)) {
      return const Scaffold(body: Center(child: Text('Error: No exam data found')));
    }

    final Unit? unit = args['unit'];
    final Subject? subject = args['subject'];
    final double score = args['score'] ?? 0.0;


    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Exam Results', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildHeroHeader(unit, subject, score),
            const SizedBox(height: 48),
            _buildMainResults(context, score),
            const SizedBox(height: 32),
            _buildAchievements(context, score),
            const SizedBox(height: 48),
            _buildActionButtons(context),
          ],
        ),
      ),
      bottomNavigationBar: const StudentBottomNav(currentIndex: 1),
    );
  }

  Widget _buildHeroHeader(Unit? unit, Subject? subject, double score) {
    final title = unit?.title ?? subject?.name ?? 'Assessment';
    return Column(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.05),
            shape: BoxShape.circle,
          ),
          child: Center(child: Icon(score >= 0.7 ? Icons.emoji_events : Icons.sentiment_dissatisfied, size: 64, color: Colors.amber)),
        ),
        const SizedBox(height: 24),
        Text(score >= 0.7 ? 'Exam Completed!' : 'Exam Finished', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(
          score >= 0.7 
            ? "You've successfully mastered $title." 
            : "You've finished the assessment for $title. Keep practicing to improve your score!",
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildMainResults(BuildContext context, double score) {
    String grade = 'Needs Improvement';
    if (score >= 0.9) grade = 'Excellent';
    else if (score >= 0.7) grade = 'Great';
    else if (score >= 0.5) grade = 'Satisfactory';

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 30)],
          ),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 160,
                    height: 160,
                    child: CircularProgressIndicator(
                      value: score,
                      strokeWidth: 12,
                      backgroundColor: Colors.grey.shade100,
                      valueColor: AlwaysStoppedAnimation<Color>(score >= 0.7 ? AppColors.primary : Colors.orange),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('${(score * 100).toInt()}%', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: score >= 0.7 ? AppColors.primary : Colors.orange)),
                      const Text('FINAL SCORE', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(color: AppColors.secondaryContainer.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.auto_awesome, color: AppColors.secondary, size: 16),
                    const SizedBox(width: 8),
                    Text('Grade: $grade', style: const TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            _buildStatCard('Correct Answers', '${(score * 20).toInt()} / 20', Icons.check_circle, AppColors.primary),
            const SizedBox(width: 16),
            _buildStatCard('Time Taken', '12m 45s', Icons.timer, Colors.orange),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [AppColors.primary, AppColors.primaryContainer]),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              const Icon(Icons.lightbulb, color: Colors.white, size: 32),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Performance Insights', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(
                      score >= 0.7 ? 'Great job! You have a solid grasp of the core concepts.' : 'Focus on the fundamental laws. Try reviewing the lesson notes again.',
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade100)),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label.toUpperCase(), style: const TextStyle(fontSize: 8, color: Colors.grey, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievements(BuildContext context, double score) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.military_tech, color: Colors.orange),
            SizedBox(width: 8),
            Text('Achievements', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            _buildAchievementItem('Topic Master', 'Over 80% score', score >= 0.8),
            const SizedBox(width: 16),
            _buildAchievementItem('Speed Demon', 'Under 15m', true),
          ],
        ),
      ],
    );
  }

  Widget _buildAchievementItem(String title, String desc, bool isUnlocked) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isUnlocked ? Colors.orange.withOpacity(0.05) : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isUnlocked ? Colors.orange.withOpacity(0.2) : Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Opacity(
              opacity: isUnlocked ? 1.0 : 0.4,
              child: const Icon(Icons.stars, size: 48, color: Colors.orange),
            ),
            const SizedBox(height: 12),
            Text(title, textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isUnlocked ? Colors.black : Colors.grey)),
            Text(desc, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            side: const BorderSide(color: AppColors.primary, width: 2),
          ),
          child: const Text('Review Answers', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 56),
            backgroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
          child: const Text('Back to Dashboard', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        ),
      ],
    );
  }
}
