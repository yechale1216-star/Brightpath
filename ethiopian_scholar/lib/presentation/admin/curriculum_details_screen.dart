import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class CurriculumDetailsScreen extends StatelessWidget {
  const CurriculumDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: AppColors.primary),
          onPressed: () {},
        ),
        title: const Text(
          'Curriculum Manager',
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
        ),
        actions: [
          const Center(child: Text('Admin User', style: TextStyle(color: Colors.grey, fontSize: 12))),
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
                backgroundColor: AppColors.primaryContainer,
                child: Icon(Icons.person, color: Colors.white, size: 20),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBreadcrumbs(),
            const SizedBox(height: 16),
            Text(
              'Grade 12: Natural Science',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            _buildHealthOverview(context),
            const SizedBox(height: 48),
            const Text('Core Subjects', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            _buildSubjectCard(context, 'Physics', '8 Units', '32 Lessons', Icons.electric_bolt, AppColors.primary),
            _buildSubjectCard(context, 'Chemistry', '7 Units', '28 Lessons', Icons.science, AppColors.secondary),
            _buildSubjectCard(context, 'Biology', '9 Units', '40 Lessons', Icons.biotech, Colors.orange, isAlert: true),
            _buildSubjectCard(context, 'Mathematics', '10 Units', '45 Lessons', Icons.calculate, AppColors.primary),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primaryContainer,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildBreadcrumbs() {
    return Row(
      children: [
        const Text('Grades', style: TextStyle(color: Colors.grey, fontSize: 12)),
        const Icon(Icons.chevron_right, size: 14, color: Colors.grey),
        Text('Grade 12', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
      ],
    );
  }

  Widget _buildHealthOverview(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildProgressCircle('85%', 'Health'),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Curriculum Health', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text('Most subjects are updated. Gaps in Math and Biology.', style: TextStyle(color: Colors.grey, fontSize: 13)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildSmallStat('Missing Docs', '12 Files', Colors.blue),
                        const SizedBox(width: 12),
                        _buildSmallStat('Late Reviews', '3 Units', Colors.red),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('6', 'Subjects'),
              _buildStatItem('42', 'Units'),
              _buildStatItem('156', 'Videos'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCircle(String percentage, String label) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 80,
          height: 80,
          child: CircularProgressIndicator(
            value: 0.85,
            strokeWidth: 8,
            backgroundColor: Colors.grey.shade100,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.secondary),
          ),
        ),
        Column(
          children: [
            Text(percentage, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.secondary)),
            Text(label.toUpperCase(), style: const TextStyle(fontSize: 8, color: Colors.grey, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  Widget _buildSmallStat(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: color.withOpacity(0.05), borderRadius: BorderRadius.circular(8)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label.toUpperCase(), style: TextStyle(fontSize: 8, color: color, fontWeight: FontWeight.bold)),
            Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildSubjectCard(BuildContext context, String title, String units, String lessons, IconData icon, Color color, {bool isAlert = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Row(
                  children: [
                    Text(units.toUpperCase(), style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 12),
                    Text(lessons, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
          if (isAlert)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Text('CRITICAL ALERT', style: TextStyle(fontSize: 8, color: Colors.red, fontWeight: FontWeight.bold)),
                Text('Content Missing', style: TextStyle(fontSize: 10, color: Colors.red)),
              ],
            ),
          const SizedBox(width: 16),
          IconButton(
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
