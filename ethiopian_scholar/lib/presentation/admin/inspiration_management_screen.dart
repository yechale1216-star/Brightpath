import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../domain/models.dart';
import '../../services/inspiration_provider.dart';

class InspirationManagementScreen extends StatelessWidget {
  const InspirationManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
        title: Text(
          'Inspiration Management',
          style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: AppColors.primary),
            onPressed: () => Provider.of<InspirationProvider>(context, listen: false).loadSlides(),
          ),
        ],
      ),
      body: Consumer<InspirationProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) return const Center(child: CircularProgressIndicator());

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStats(context, provider.slides),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Active Slides', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.pushNamed(context, '/admin/inspiration-editor'),
                      icon: const Icon(Icons.add_rounded, size: 20),
                      label: const Text('Add New Slide'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                provider.slides.isEmpty 
                  ? _buildEmptyState(context)
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: provider.slides.length,
                      itemBuilder: (context, index) {
                        return _buildSlideCard(context, provider, provider.slides[index]);
                      },
                    ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStats(BuildContext context, List<InspirationSlide> slides) {
    return Row(
      children: [
        _buildStatCard(context, 'Total Slides', slides.length.toString(), Icons.layers_rounded, Colors.blue),
        const SizedBox(width: 16),
        _buildStatCard(context, 'Active', slides.length.toString(), Icons.check_circle_rounded, Colors.green),
        const SizedBox(width: 16),
        _buildStatCard(context, 'Types', '4', Icons.category_rounded, Colors.orange),
      ],
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
            Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildSlideCard(BuildContext context, InspirationProvider provider, InspirationSlide slide) {
    Color typeColor;
    switch (slide.type) {
      case InspirationType.quote: typeColor = Colors.blue; break;
      case InspirationType.tip: typeColor = Colors.green; break;
      case InspirationType.challenge: typeColor = Colors.orange; break;
      case InspirationType.progress: typeColor = Colors.purple; break;
      default: typeColor = Colors.grey;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: typeColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(_getIconForType(slide.type), color: typeColor),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: typeColor, borderRadius: BorderRadius.circular(4)),
              child: Text(slide.type.name.toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 8),
            Text('Priority: ${slide.priority}', style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(
            slide.text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit_rounded, color: Colors.blue),
              onPressed: () => Navigator.pushNamed(context, '/admin/inspiration-editor', arguments: slide),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded, color: Colors.red),
              onPressed: () => _confirmDelete(context, provider, slide),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForType(InspirationType type) {
    switch (type) {
      case InspirationType.quote: return Icons.format_quote_rounded;
      case InspirationType.tip: return Icons.lightbulb_rounded;
      case InspirationType.challenge: return Icons.bolt_rounded;
      case InspirationType.progress: return Icons.trending_up_rounded;
      default: return Icons.info_rounded;
    }
  }

  void _confirmDelete(BuildContext context, InspirationProvider provider, InspirationSlide slide) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Slide?'),
        content: Text('Are you sure you want to delete this ${slide.type.name} slide?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              provider.deleteSlide(slide.id);
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 40),
          Icon(Icons.layers_clear_rounded, size: 64, color: Colors.grey.withOpacity(0.5)),
          const SizedBox(height: 16),
          const Text('No slides found', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
        ],
      ),
    );
  }
}
