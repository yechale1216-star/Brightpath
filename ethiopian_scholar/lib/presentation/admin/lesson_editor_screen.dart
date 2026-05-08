import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../domain/models.dart';

class LessonEditorScreen extends StatefulWidget {
  const LessonEditorScreen({super.key});

  @override
  State<LessonEditorScreen> createState() => _LessonEditorScreenState();
}

class _LessonEditorScreenState extends State<LessonEditorScreen> {
  late Lesson _lesson;
  late Subject _subject;
  late Unit _unit;
  bool _isNewLesson = false;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _videoUrlController = TextEditingController();
  final TextEditingController _videoTitleController = TextEditingController();

  List<ContentType> _contentSequence = [
    ContentType.video,
    ContentType.notes,
    ContentType.quiz,
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null) {
      _subject = args['subject'];
      _unit = args['unit'];
      final passedLesson = args['lesson'] as Lesson?;
      
      if (passedLesson == null) {
        _isNewLesson = true;
        _lesson = Lesson(
          id: 'lesson-${DateTime.now().millisecondsSinceEpoch}',
          title: '',
          videoUrl: '',
          notes: '',
          isDraft: true,
        );
      } else {
        _lesson = passedLesson;
        _titleController.text = _lesson.title;
        _notesController.text = _lesson.notes;
        _videoUrlController.text = _lesson.videoUrl;
        _videoTitleController.text = 'Main Video'; // Simplified
      }
    }
  }

  void _saveLesson() {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a lesson title.')),
      );
      return;
    }

    _lesson = Lesson(
      id: _lesson.id,
      title: _titleController.text,
      videoUrl: _videoUrlController.text,
      notes: _notesController.text,
      isDraft: _lesson.isDraft,
      quiz: _lesson.quiz,
      // For content reordering, we can encode it into contents or just keep it simple
    );

    if (_isNewLesson) {
      _unit.lessons.add(_lesson);
    } else {
      final index = _unit.lessons.indexWhere((l) => l.id == _lesson.id);
      if (index != -1) {
        _unit.lessons[index] = _lesson;
      }
    }
    
    Navigator.pop(context);
  }

  void _showReorderDialog() {
    showDialog(
      context: context,
      builder: (context) {
        List<ContentType> tempSequence = List.from(_contentSequence);
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Reorder Lesson Content', style: TextStyle(fontWeight: FontWeight.bold)),
              content: SizedBox(
                width: double.maxFinite,
                height: 200,
                child: ReorderableListView(
                  onReorder: (oldIndex, newIndex) {
                    setDialogState(() {
                      if (newIndex > oldIndex) newIndex -= 1;
                      final item = tempSequence.removeAt(oldIndex);
                      tempSequence.insert(newIndex, item);
                    });
                  },
                  children: tempSequence.map((type) {
                    IconData icon;
                    String label;
                    if (type == ContentType.video) { icon = Icons.play_circle_fill_rounded; label = 'Video'; }
                    else if (type == ContentType.notes) { icon = Icons.article_rounded; label = 'Notes'; }
                    else { icon = Icons.quiz_rounded; label = 'Quiz'; }
                    
                    return ListTile(
                      key: ValueKey(type),
                      leading: Icon(icon, color: AppColors.primary),
                      title: Text(label),
                      trailing: const Icon(Icons.drag_indicator_rounded),
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                ElevatedButton(
                  onPressed: () {
                    setState(() => _contentSequence = tempSequence);
                    Navigator.pop(context);
                  },
                  child: const Text('Apply'),
                ),
              ],
            );
          }
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.surface,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.close_rounded, color: AppColors.primary),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            _isNewLesson ? 'Create Lesson' : 'Edit Lesson',
            style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w900, fontSize: 17),
          ),
          actions: [
            Row(
              children: [
                const Text('Draft', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
                Switch(
                  value: !_lesson.isDraft,
                  activeColor: Colors.green,
                  onChanged: (val) {
                    setState(() {
                      _lesson = Lesson(
                        id: _lesson.id, title: _lesson.title, videoUrl: _lesson.videoUrl, notes: _lesson.notes,
                        isDraft: !val, quiz: _lesson.quiz, contents: _lesson.contents, isCompleted: _lesson.isCompleted
                      );
                    });
                  },
                ),
                const Text('Publish', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                const SizedBox(width: 16),
              ],
            ),
            TextButton(
              onPressed: _saveLesson,
              child: const Text('Save', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(130),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: TextField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      hintText: 'Lesson Title',
                      filled: true,
                      fillColor: Theme.of(context).brightness == Brightness.light ? const Color(0xFFF1F5F9) : Colors.white.withOpacity(0.05),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                Container(
                  color: Theme.of(context).colorScheme.surface,
                  child: TabBar(
                    labelColor: AppColors.primary,
                    unselectedLabelColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                    indicatorColor: AppColors.primary,
                    indicatorWeight: 3,
                    labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                    tabs: [
                      const Tab(icon: Icon(Icons.article_rounded, size: 20), text: 'Notes'),
                      const Tab(icon: Icon(Icons.play_circle_fill_rounded, size: 20), text: 'Video'),
                      const Tab(icon: Icon(Icons.quiz_rounded, size: 20), text: 'Quiz'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _buildNotesEditor(),
            _buildVideoEditor(),
            _buildQuizEditor(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _showReorderDialog,
          backgroundColor: Theme.of(context).colorScheme.surface,
          child: const Icon(Icons.layers_rounded, color: AppColors.primary),
          tooltip: 'Reorder Content',
        ),
      ),
    );
  }

  Widget _buildNotesEditor() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📝 Rich Text Notes',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Theme.of(context).colorScheme.onSurface),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: Theme.of(context).dividerColor)),
                    ),
                    child: Row(
                      children: [
                        IconButton(icon: const Icon(Icons.format_bold_rounded), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.format_italic_rounded), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.format_list_bulleted_rounded), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.image_rounded), onPressed: () {}),
                      ],
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _notesController,
                      maxLines: null,
                      expands: true,
                      decoration: const InputDecoration(
                        hintText: 'Type your lesson notes, formulas, or markdown here...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoEditor() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🎥 Video Content',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Theme.of(context).colorScheme.onSurface),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: Column(
              children: [
                InkWell(
                  onTap: () {
                    // Simulating local upload
                  },
                  child: Container(
                    height: 120,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.light ? const Color(0xFFF8FAFC) : Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Theme.of(context).dividerColor, style: BorderStyle.solid),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.cloud_upload_rounded, size: 32, color: AppColors.primary),
                        SizedBox(height: 8),
                        Text('Upload MP4 Video', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                        Text('Max size 50MB', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  child: Text('OR', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                ),
                TextField(
                  controller: _videoUrlController,
                  decoration: InputDecoration(
                    labelText: 'External Video Link (YouTube/Vimeo)',
                    prefixIcon: const Icon(Icons.link_rounded),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _videoTitleController,
                  decoration: InputDecoration(
                    labelText: 'Video Title',
                    prefixIcon: const Icon(Icons.title_rounded),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizEditor() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🧠 Formative Assessment',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Theme.of(context).colorScheme.onSurface),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.quiz_rounded, size: 64, color: AppColors.primary.withOpacity(0.5)),
                  const SizedBox(height: 16),
                  const Text(
                    'Embedded Lesson Quiz',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ensure students understand the material before proceeding. Quizzes added here will appear at the end of the lesson.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/admin/exam-editor', arguments: {
                        'subject': _subject,
                        'unit': _unit,
                        'lesson': _lesson,
                        'exam': _lesson.quiz,
                      }).then((_) => setState(() {}));
                    },
                    icon: const Icon(Icons.add_rounded),
                    label: Text(_lesson.quiz == null ? 'Build Quiz Questions' : 'Edit Quiz Questions'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
