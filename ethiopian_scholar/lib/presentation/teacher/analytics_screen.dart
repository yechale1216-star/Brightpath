import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../widgets/app_drawer.dart';


class TeacherAnalyticsScreen extends StatelessWidget {
  const TeacherAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const AppDrawer(role: UserRole.teacher, currentRoute: '/teacher/analytics'),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: AppColors.primary),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          'Performance Analytics',
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'logout') {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
            offset: const Offset(0, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red, size: 20),
                    SizedBox(width: 12),
                    Text('Logout', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
            child: const Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuAasKfmAR7ibT0_5IoOjUGYB2UzykGsp3kHc6tLnLcYNqPRDNC4GQsch2bUKXF3I7mmNuwrcNb-5ayq0N78I8qonWrO36QT1pD3KmckJpK_UCNXtZIvXJ3gKk9QmTV-LNPQszorAlbW3mIHMiWOZVlfP1PA43SAM_XQze-oerTbcC41fvnCOzFQDGqdNuedHsk3NMQ2x8-Af10KZNYVfTupfBr1qdOXNoD3UXwNHGnO7i5-PmgGji54gJdcqAhaOrg1bcsYwywcPzxD'),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildSummaryGrid(),
            const SizedBox(height: 24),
            _buildPerformanceTrends(context),
            const SizedBox(height: 24),
            _buildSubjectLoad(context),
            const SizedBox(height: 24),
            _buildStudentInsights(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryGrid() {
    return Column(
      children: [
        _buildSummaryCard('AVERAGE CLASS SCORE', '78%', Icons.analytics, AppColors.primary, '+2.4% vs last unit', Colors.green),
        const SizedBox(height: 16),
        _buildSummaryCard('ATTENDANCE & ENGAGEMENT', '92%', Icons.people, AppColors.secondary, 'Consistent', AppColors.tertiary),
        const SizedBox(height: 16),
        _buildSummaryCard('ASSIGNMENTS COMPLETED', '94%', Icons.assignment_turned_in, AppColors.tertiary, '480/512', AppColors.secondary),
      ],
    );
  }

  Widget _buildSummaryCard(String label, String value, IconData icon, Color color, String sub, Color subColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.shade100)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 20)),
              Text(sub, style: TextStyle(color: subColor, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(color: color, fontSize: 32, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildPerformanceTrends(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.shade100)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Performance Trends', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
                child: const Text('Last 4 Units', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 32),
          SizedBox(
            height: 150,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildBar(0.6, 'U1'),
                _buildBar(0.75, 'U2'),
                _buildBar(0.7, 'U3'),
                _buildBar(0.9, 'U4', isHighlight: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBar(double heightFactor, String label, {bool isHighlight = false}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 40,
          height: 100 * heightFactor,
          decoration: BoxDecoration(
            color: isHighlight ? AppColors.primary : AppColors.primary.withOpacity(0.2),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(fontSize: 10, fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal, color: isHighlight ? AppColors.primary : Colors.grey)),
      ],
    );
  }

  Widget _buildSubjectLoad(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.shade100)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Subject Load', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          _buildSubjectItem('Physics (Grade 11)', '120 Students', '82%', AppColors.primary),
          const SizedBox(height: 16),
          _buildSubjectItem('Chemistry (Grade 12)', '95 Students', '74%', AppColors.secondary),
          const SizedBox(height: 24),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pushReplacementNamed(context, '/teacher/dashboard'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Manage Unit Content', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
              side: const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Detailed Report', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectItem(String title, String students, String avg, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color.withOpacity(0.05), borderRadius: BorderRadius.circular(16), border: Border.all(color: color.withOpacity(0.1))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            Text(students, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ]),
          Text('Avg: $avg', style: TextStyle(color: color, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }

  Widget _buildStudentInsights(BuildContext context) {
    return Column(
      children: [
        _buildInsightSection('High Performers', Icons.workspace_premium, AppColors.tertiary, [
          _buildPerformer('Abebe Bikila', 'Grade 11-A', '98%', '12d', 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6'),
          _buildPerformer('Lili Tesfaye', 'Grade 12-C', '95%', '8d', 'https://images.unsplash.com/photo-1517841905240-472988babdf9'),
        ]),
        const SizedBox(height: 24),
        _buildInsightSection('Needs Support', Icons.error, Colors.red, [
          _buildNudgeItem('Samuel Girma', 'Missed 3 assignments', 'Nudge'),
          _buildNudgeItem('Bethelhem T.', 'Score dropped by 15%', 'Schedule'),
        ]),
      ],
    );
  }

  Widget _buildInsightSection(String title, IconData icon, Color color, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.shade100)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [Icon(icon, color: color, size: 20), const SizedBox(width: 8), Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
          const SizedBox(height: 24),
          ...children,
        ],
      ),
    );
  }

  Widget _buildPerformer(String name, String sub, String score, String streak, String imageUrl) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          CircleAvatar(radius: 20, backgroundImage: NetworkImage(imageUrl)),
          const SizedBox(width: 16),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold)), Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 12))])),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(score, style: const TextStyle(color: AppColors.tertiary, fontWeight: FontWeight.bold, fontSize: 16)), Text('STREAK: $streak', style: const TextStyle(color: Colors.grey, fontSize: 8, fontWeight: FontWeight.bold))]),
        ],
      ),
    );
  }

  Widget _buildNudgeItem(String name, String reason, String action) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.red.withOpacity(0.05), borderRadius: BorderRadius.circular(16), border: const Border(left: BorderSide(color: Colors.red, width: 4))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold)), Text(reason, style: const TextStyle(color: Colors.grey, fontSize: 12))]),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              minimumSize: const Size(80, 32),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(action, style: const TextStyle(color: Colors.white, fontSize: 12)),
          ),
        ],
      ),
    );
  }

}
