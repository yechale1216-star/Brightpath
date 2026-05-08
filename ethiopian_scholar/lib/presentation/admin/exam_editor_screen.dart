import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../domain/models.dart';

class ExamEditorScreen extends StatefulWidget {
  const ExamEditorScreen({super.key});

  @override
  State<ExamEditorScreen> createState() => _ExamEditorScreenState();
}

class _ExamEditorScreenState extends State<ExamEditorScreen> {
  late Exam _exam;
  bool _isNewExam = false;
  late Unit? _unit;
  late Subject _subject;
  late Lesson? _lesson;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _timeLimitController = TextEditingController();
  final TextEditingController _passingScoreController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null) {
      _subject = args['subject'];
      _unit = args['unit']; // Can be null if it's a Subject Mastery Exam or Lesson Quiz
      _lesson = args['lesson']; // Present for Lesson Quizzes
      final passedExam = args['exam'] as Exam?;

      if (passedExam == null) {
        _isNewExam = true;
        String title = 'Assessment';
        if (_lesson != null) title = '${_lesson!.title} Quiz';
        else if (_unit != null) title = 'Unit ${_unit!.unitNumber} Final Exam';
        else title = '${_subject.name} Mastery Exam';

        _exam = Exam(
          id: 'exam-${DateTime.now().millisecondsSinceEpoch}',
          title: title,
          description: '',
          timeLimitMinutes: _lesson != null ? 15 : 45,
          passingScorePercentage: _lesson != null ? 70.0 : 80.0,
          questions: [],
        );
      } else {
        _exam = passedExam;
      }

      _titleController.text = _exam.title;
      _descController.text = _exam.description;
      _timeLimitController.text = _exam.timeLimitMinutes.toString();
      _passingScoreController.text = _exam.passingScorePercentage.toString();
    }
  }

  void _saveExam() {
    final int timeLimit = int.tryParse(_timeLimitController.text) ?? 45;
    final double passingScore = double.tryParse(_passingScoreController.text) ?? 80.0;

    _exam = Exam(
      id: _exam.id,
      title: _titleController.text,
      description: _descController.text,
      timeLimitMinutes: timeLimit,
      passingScorePercentage: passingScore,
      questions: _exam.questions,
    );

    if (_lesson != null) {
      _lesson!.quiz = _exam;
    } else if (_unit != null) {
      _unit!.unitExam = _exam;
    } else {
      _subject.masteryExam = _exam;
    }

    Navigator.pop(context);
  }

  void _showAddQuestionDialog() {
    String questionText = '';
    List<String> options = ['', '', '', ''];
    int correctIndex = 0;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Question'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  onChanged: (v) => questionText = v,
                  decoration: const InputDecoration(labelText: 'Question Text'),
                ),
                const SizedBox(height: 16),
                ...List.generate(4, (i) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Radio<int>(
                        value: i,
                        groupValue: correctIndex,
                        onChanged: (v) => setDialogState(() => correctIndex = v!),
                      ),
                      Expanded(
                        child: TextField(
                          onChanged: (v) => options[i] = v,
                          decoration: InputDecoration(labelText: 'Option ${i + 1}'),
                        ),
                      ),
                    ],
                  ),
                )),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (questionText.isNotEmpty && options.every((o) => o.isNotEmpty)) {
                  setState(() {
                    _exam.questions.add(Question(
                      text: questionText,
                      options: options,
                      correctOptionIndex: correctIndex,
                      type: QuestionType.multipleChoice,
                    ));
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _isNewExam ? 'Configure Exam' : 'Edit Exam',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w900,
                fontSize: 17,
              ),
            ),
            Text(
              _lesson != null ? 'Lesson Quiz' : (_unit != null ? 'Unit ${_unit!.unitNumber} Assessment' : '${_subject.name} Mastery'),
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: _saveExam,
            child: const Text('Save Exam', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Configuration Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Theme.of(context).dividerColor),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(Theme.of(context).brightness == Brightness.light ? 0.02 : 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Exam Configuration',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      labelText: 'Exam Title',
                      prefixIcon: const Icon(Icons.title_rounded),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _descController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: 'Description / Instructions',
                      prefixIcon: const Icon(Icons.description_rounded),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _timeLimitController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Time Limit (mins)',
                            prefixIcon: const Icon(Icons.timer_rounded),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: _passingScoreController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Passing Score (%)',
                            prefixIcon: const Icon(Icons.verified_rounded),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Question Builder Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Question Builder',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.upload_file_rounded, size: 18),
                  label: const Text('Bulk Import CSV'),
                )
              ],
            ),
            const SizedBox(height: 8),

            // Question List
            if (_exam.questions.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Theme.of(context).dividerColor, style: BorderStyle.solid),
                ),
                child: Column(
                  children: [
                    Icon(Icons.quiz_outlined, size: 48, color: Colors.grey.shade400),
                    const SizedBox(height: 12),
                    const Text('No questions added yet', style: TextStyle(fontWeight: FontWeight.bold)),
                    const Text('Start adding questions manually or import via CSV.', style: TextStyle(color: Colors.grey, fontSize: 13)),
                  ],
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _exam.questions.length,
                itemBuilder: (context, index) {
                  final question = _exam.questions[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    color: Theme.of(context).colorScheme.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: Theme.of(context).dividerColor),
                    ),
                    elevation: 0,
                    child: ListTile(
                      leading: CircleAvatar(
                        radius: 14,
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        child: Text('${index + 1}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      ),
                      title: Text(question.text, maxLines: 2, overflow: TextOverflow.ellipsis),
                      subtitle: Text('${question.options.length} Options', style: const TextStyle(fontSize: 12)),
                      trailing: IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () {}),
                    ),
                  );
                },
              ),
            
            const SizedBox(height: 24),
            // Add Question Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: _showAddQuestionDialog,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add Question', style: TextStyle(fontWeight: FontWeight.bold)),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary, width: 2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}
