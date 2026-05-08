import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/app_colors.dart';
import '../../domain/models.dart';
import '../../services/course_provider.dart';
import '../widgets/app_drawer.dart';

class AdminCurriculumScreen extends StatefulWidget {
  const AdminCurriculumScreen({super.key});

  @override
  State<AdminCurriculumScreen> createState() => _AdminCurriculumScreenState();
}

class _AdminCurriculumScreenState extends State<AdminCurriculumScreen> {
  int _selectedGrade = 12;
  final List<int> _grades = [12, 11, 10, 9];
  StreamType? _selectedStreamFilter = StreamType.natural;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CourseProvider>(context, listen: false).loadAllSubjects();
    });
  }

  Future<String?> _pickImage(String type) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      return 'https://cdn.ethiopianscholar.com/assets/${type}_${DateTime.now().millisecondsSinceEpoch}.jpg';
    }
    return null;
  }

  void _addSubject(CourseProvider provider) {
    String subjectName = '';
    String bannerUrl = '';
    String description = '';
    Color pickerColor = AppColors.secondary;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: const Text('New Subject Architecture', style: TextStyle(fontWeight: FontWeight.w900)),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'GRADE $_selectedGrade ${_selectedGrade >= 11 ? '• ${_selectedStreamFilter == StreamType.natural ? 'NATURAL' : 'SOCIAL'}' : ''}',
                      style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary, letterSpacing: 1.2),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      onChanged: (val) => subjectName = val,
                      decoration: const InputDecoration(labelText: 'Subject Title', hintText: 'e.g. Quantum Physics'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      onChanged: (val) => description = val,
                      decoration: const InputDecoration(labelText: 'Description', hintText: 'Subject overview...'),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 24),
                    InkWell(
                      onTap: () async {
                        final url = await _pickImage('banner');
                        if (url != null) setDialogState(() => bannerUrl = url);
                      },
                      child: Container(
                        height: 80,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                        ),
                        child: bannerUrl.isEmpty
                            ? const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_photo_alternate_rounded, color: Colors.grey),
                                  Text('Upload 21:9 Banner', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                ],
                              )
                            : const Center(child: Icon(Icons.check_circle_rounded, color: Colors.green)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Text('Theme Color:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Pick Theme Color'),
                                content: SingleChildScrollView(
                                  child: ColorPicker(
                                    pickerColor: pickerColor,
                                    onColorChanged: (c) => setDialogState(() => pickerColor = c),
                                  ),
                                ),
                                actions: [
                                  TextButton(onPressed: () => Navigator.pop(context), child: const Text('Done')),
                                ],
                              ),
                            );
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(color: pickerColor, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                ElevatedButton(
                  onPressed: () {
                    if (subjectName.isNotEmpty) {
                      final newSubject = Subject(
                        id: 'sub-${DateTime.now().millisecondsSinceEpoch}',
                        name: subjectName,
                        bannerUrl: bannerUrl.isEmpty ? 'https://images.unsplash.com/photo-1636466497217-26a8cbeaf0aa' : bannerUrl,
                        description: description,
                        primaryColor: pickerColor,
                        units: [],
                        grade: _selectedGrade,
                        stream: _selectedGrade >= 11 ? _selectedStreamFilter : null,
                      );
                      provider.addSubject(newSubject);
                    }
                    Navigator.pop(context);
                  },
                  child: const Text('Initialize'),
                ),
              ],
            );
          },
        );
      },
    );
  }


  void _addUnit(CourseProvider provider, String subjectId) {
    String unitTitle = '';
    String unitDescription = '';
    String thumbnailUrl = '';

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: const Text('Add Unit', style: TextStyle(fontWeight: FontWeight.w900)),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      onChanged: (val) => unitTitle = val,
                      decoration: const InputDecoration(labelText: 'Unit Title *', hintText: 'e.g. Kinematics'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      onChanged: (val) => unitDescription = val,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Unit Description *',
                        hintText: 'Brief overview of what students will learn...',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                      onTap: () async {
                        final url = await _pickImage('thumbnail');
                        if (url != null) setDialogState(() => thumbnailUrl = url);
                      },
                      child: Container(
                        height: 60,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                        ),
                        child: thumbnailUrl.isEmpty
                            ? const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_photo_alternate_rounded, color: Colors.grey, size: 18),
                                  SizedBox(width: 8),
                                  Text('Upload 16:9 Thumbnail (optional)', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                ],
                              )
                            : const Center(child: Icon(Icons.check_circle_rounded, color: Colors.green, size: 24)),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                ElevatedButton(
                  onPressed: () {
                    if (unitTitle.isNotEmpty) {
                      final newUnit = Unit(
                        id: 'unit-${DateTime.now().millisecondsSinceEpoch}',
                        unitNumber: 0,
                        title: unitTitle,
                        thumbnailUrl: thumbnailUrl.isEmpty ? 'https://images.unsplash.com/photo-1532187875605-7fe358031c9a' : thumbnailUrl,
                        description: unitDescription,
                        lessons: [],
                      );
                      provider.addUnit(subjectId, newUnit);
                    }
                    Navigator.pop(context);
                  },
                  child: const Text('Add Unit'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final courseProvider = Provider.of<CourseProvider>(context);
    final filteredSubjects = courseProvider.allSubjects.where((s) => 
      s.grade == _selectedGrade && 
      (_selectedStreamFilter == null || s.stream == null || s.stream == _selectedStreamFilter)
    ).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      drawer: const AppDrawer(role: UserRole.admin, currentRoute: '/admin/curriculum'),
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          _buildSecondaryToolbar(context),
          Expanded(
            child: courseProvider.isLoading 
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildGradeSelector(),
                      const SizedBox(height: 32),
                      _buildSubjectList(courseProvider, filteredSubjects),
                    ],
                  ),
                ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addSubject(courseProvider),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text('New Subject', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu, color: AppColors.primary, size: 24),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: const Text(
        'Curriculum Architecture',
        style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.w900, fontSize: 18),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh_rounded, color: Color(0xFF64748B)),
          onPressed: () => Provider.of<CourseProvider>(context, listen: false).loadAllSubjects(),
        ),
      ],
    );
  }

  Widget _buildSecondaryToolbar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
      ),
      child: Row(
        children: [
          _buildToolbarChip('Academic Year 2024', Icons.calendar_today_rounded),
          const SizedBox(width: 12),
          _buildToolbarChip('Curriculum Map', Icons.map_outlined),
        ],


      ),
    );
  }

  Widget _buildToolbarChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: const Color(0xFF64748B)),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF475569))),
        ],
      ),
    );
  }

  Widget _buildGradeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('ARCHITECTURAL LAYER', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2)),
        const SizedBox(height: 12),
        SizedBox(
          height: 48,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _grades.length,
            itemBuilder: (context, index) {
              final grade = _grades[index];
              final isSelected = _selectedGrade == grade;
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: ChoiceChip(
                  label: Text('Grade $grade'),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedGrade = grade;
                        if (grade >= 11 && _selectedStreamFilter == StreamType.none) {
                          _selectedStreamFilter = StreamType.natural;
                        } else if (grade < 11) {
                          _selectedStreamFilter = StreamType.none;
                        }
                      });
                    }
                  },
                  selectedColor: AppColors.primary,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF64748B),
                    fontWeight: FontWeight.w900,
                  ),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: isSelected ? AppColors.primary : const Color(0xFFE2E8F0)),
                  ),
                ),
              );
            },
          ),
        ),
        if (_selectedGrade >= 11) ...[
          const SizedBox(height: 24),
          const Text('ACADEMIC STREAM', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2)),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStreamChip(StreamType.natural, 'Natural Science', Icons.science_outlined),
              const SizedBox(width: 12),
              _buildStreamChip(StreamType.social, 'Social Science', Icons.public_outlined),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildStreamChip(StreamType type, String label, IconData icon) {
    final isSelected = _selectedStreamFilter == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedStreamFilter = type),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: isSelected ? AppColors.primary : const Color(0xFFE2E8F0)),
            boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 12, offset: const Offset(0, 4))] : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: isSelected ? Colors.white : AppColors.primary),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF1E293B),
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildSubjectList(CourseProvider provider, List<Subject> subjects) {
    if (subjects.isEmpty) {
      return Center(
        child: Column(
          children: [
            const SizedBox(height: 60),
            Icon(Icons.auto_stories_rounded, size: 64, color: Colors.grey.shade200),
            const SizedBox(height: 16),
            const Text('No curriculum defined for this grade', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
          ],
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        final subject = subjects[index];
        return _buildSubjectCard(provider, subject);
      },
    );
  }

  Widget _buildSubjectCard(CourseProvider provider, Subject subject) {
    return Container(
      margin: const EdgeInsets.only(bottom: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(color: const Color(0xFF0F172A).withOpacity(0.04), blurRadius: 24, offset: const Offset(0, 12)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: AspectRatio(
              aspectRatio: 21 / 9,
              child: Stack(
                children: [
                  Image.network(subject.bannerUrl, width: double.infinity, fit: BoxFit.cover),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    right: 16,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                subject.name,
                                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white),
                              ),
                              Text(
                                subject.description,
                                style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.8)),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        _buildActionMenu(provider, subject, isDark: true),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('CURRICULUM STATUS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF64748B), letterSpacing: 1.5)),
                    SizedBox(height: 4),
                    Text('Structure defined with all modules.', style: TextStyle(fontSize: 12, color: Color(0xFF475569))),
                  ],
                ),
              ],
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/admin/unit-management', arguments: subject);
                },
                icon: const Icon(Icons.layers_outlined, size: 20),
                label: const Text('Manage Units & Modules', style: TextStyle(fontWeight: FontWeight.w900)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
              ),
            ),
          ),
        ],
      ),
    );

  }

  Widget _buildUnitTile(CourseProvider provider, String subjectId, Unit unit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Container(
            width: 100,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(image: NetworkImage(unit.thumbnailUrl), fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MODULE ${unit.unitNumber.toString().padLeft(2, '0')}', 
                  style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: AppColors.primary, letterSpacing: 0.5)
                ),
                Text(
                  unit.title, 
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Text('${unit.lessons.length} L', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Color(0xFF64748B))),
          const SizedBox(width: 12),
          IconButton(
            icon: const Icon(Icons.remove_circle_outline_rounded, color: Color(0xFFF43F5E), size: 20),
            onPressed: () => provider.deleteUnit(subjectId, unit.id),
          ),
        ],
      ),
    );
  }

  Widget _buildAddUnitButton(CourseProvider provider, String subjectId) {
    return InkWell(
      onTap: () => _addUnit(provider, subjectId),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primary.withOpacity(0.3), style: BorderStyle.solid),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline_rounded, color: AppColors.primary, size: 20),
            const SizedBox(width: 12),
            const Text('Append Unit Structure', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionMenu(CourseProvider provider, Subject subject, {bool isDark = false}) {
    return PopupMenuButton(
      icon: Icon(Icons.more_vert_rounded, color: isDark ? Colors.white : const Color(0xFF64748B)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      itemBuilder: (context) => [
        const PopupMenuItem(
          child: Row(children: [Icon(Icons.edit_rounded, size: 18), SizedBox(width: 12), Text('Modify Subject')]),
        ),
        PopupMenuItem(
          onTap: () => provider.deleteSubject(subject.id),
          child: const Row(children: [Icon(Icons.delete_outline_rounded, size: 18, color: Colors.red), SizedBox(width: 12), Text('Purge Subject', style: TextStyle(color: Colors.red))]),
        ),
      ],
    );
  }
}
