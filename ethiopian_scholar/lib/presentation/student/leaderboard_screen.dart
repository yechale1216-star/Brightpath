import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../services/gamification_provider.dart';
import '../../services/user_provider.dart';
import '../widgets/app_drawer.dart';
import '../widgets/student_bottom_nav.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gamification = Provider.of<GamificationProvider>(context);
    final user = Provider.of<UserProvider>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      drawer: const AppDrawer(role: UserRole.student, currentRoute: '/leaderboard'),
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
          'Leaderboard',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildToggle(context),
            const SizedBox(height: 48),
            _buildPodium(context, gamification, user),
            const SizedBox(height: 48),
            _buildUserRankHighlight(context, gamification, user),
            const SizedBox(height: 24),
            _buildRankingsList(context),
          ],
        ),
      ),
      bottomNavigationBar: const StudentBottomNav(currentIndex: 0),
    );
  }


  Widget _buildToggle(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildToggleButton(context, 'Class', true),
          _buildToggleButton(context, 'Global', false),
        ],
      ),
    );
  }

  Widget _buildToggleButton(BuildContext context, String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Theme.of(context).cardTheme.color : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)] : null,
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? AppColors.primary : Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildPodium(BuildContext context, GamificationProvider gamification, UserProvider user) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildPodiumItem(context, 'Abebe B.', '2,840', '2', const Color(0xFFC0C0C0), 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d', 100),
        _buildPodiumItem(context, 'Selam W.', '3,120', '1', const Color(0xFFFFD700), 'https://images.unsplash.com/photo-1494790108377-be9c29b29330', 140, isFirst: true),
        _buildPodiumItem(context, user.name, gamification.xp.toString(), 'YOU', const Color(0xFFCD7F32), 'https://lh3.googleusercontent.com/aida-public/AB6AXuBSBsiDkBi78nYd-HrlHbYH2Caf_MElcE0MmjS1NgsjUcUlBTYXjn9M-X7NRnRkXIblS5t2LZUBq-xoC2gwmQJ_uHOqLCGKCyRevry9KNhTMKqNN7nykXQ6tISFFE1oZRi59zpBoi1dy6amigIhKsTYtb4RApvzIzep1610xa6LtxIK18-Pzwqyyo7Mni5bzIKGKkln6uCKcBPcd3CBEprtxLZSVQ6QIVwqIK8nAbjnl5ebsWXW29p6MaE4el8RkcRJpYb7pJ9PskAT', 90),
      ],
    );
  }

  Widget _buildPodiumItem(BuildContext context, String name, String pts, String rank, Color color, String imageUrl, double height, {bool isFirst = false}) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                width: isFirst ? 100 : 80,
                height: isFirst ? 100 : 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: 4),
                  image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
                ),
              ),
            ),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: color.withOpacity(0.4), blurRadius: 8)],
              ),
              child: Center(child: Text(rank, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: rank == 'YOU' ? 8 : 12))),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: isFirst ? 140 : 100,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isFirst ? AppColors.primaryContainer : Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: (isFirst ? AppColors.primary : Colors.black).withOpacity(0.1), blurRadius: 20)],
          ),
          child: Column(
            children: [
              Text(name, style: TextStyle(fontWeight: FontWeight.bold, color: isFirst ? Colors.white : Theme.of(context).textTheme.bodyLarge?.color), maxLines: 1, overflow: TextOverflow.ellipsis),
              Text('$pts pts', style: TextStyle(color: isFirst ? Colors.white70 : AppColors.primary, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildUserRankHighlight(BuildContext context, GamificationProvider gamification, UserProvider user) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.light ? AppColors.surface : Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(color: AppColors.primaryContainer, shape: BoxShape.circle),
                child: const Center(child: Text('3', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('You are #3', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text('Top 3% of your class', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${gamification.xp} pts', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 18)),
              Text('LEVEL ${gamification.level}', style: TextStyle(color: Colors.grey.shade600, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRankingsList(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('RANKINGS 4-100', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                TextButton.icon(onPressed: () {}, icon: const Icon(Icons.my_location, size: 16), label: const Text('Find Me')),
              ],
            ),
          ),
          const Divider(height: 1),
          _buildRankItem('4', 'Kebede G.', '2,400', 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6'),
          _buildRankItem('5', 'Tigist M.', '2,385', 'https://images.unsplash.com/photo-1517841905240-472988babdf9'),
          _buildRankItem('6', 'Dawit H.', '2,310', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d'),
        ],
      ),
    );
  }

  Widget _buildRankItem(String rank, String name, String pts, String imageUrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(width: 32, child: Text(rank, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))),
              CircleAvatar(radius: 20, backgroundImage: NetworkImage(imageUrl)),
              const SizedBox(width: 16),
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          Text('$pts pts', style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
