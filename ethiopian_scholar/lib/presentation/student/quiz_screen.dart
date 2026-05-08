import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../domain/models.dart';
import '../../services/course_provider.dart';
import '../../services/gamification_provider.dart';


class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _selectedOption = -1;
  String _essayResponse = '';
  final TextEditingController _essayController = TextEditingController();
  int _currentQuestionIndex = 0;
  List<Question> _activeQuestions = [];
  int _correctAnswers = 0;


  final List<Question> _fallbackQuestions = [
    Question(
      text: 'Which of the following best describes the Second Law of Thermodynamics?',
      options: [
        'Entropy remains constant throughout the entire reversible cycle.',
        'The total entropy of the universe increases due to irreversibility in real cycles.',
        'Entropy decreases in a closed system when heat is added from a reservoir.',
        'The Second Law suggests entropy only matters in open systems.',
      ],
      correctOptionIndex: 1,
      type: QuestionType.multipleChoice,
    ),
    Question(
      text: 'The powerhouse of the cell is the Mitochondria.',
      type: QuestionType.trueFalse,
      correctOptionIndex: 0,
      options: ['True', 'False'],
    ),
    Question(
      text: 'Discuss the role of the cell membrane in maintaining homeostasis. Include specific examples.',
      type: QuestionType.essay,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final Unit? unit = args?['unit'];
    final Subject? subject = args?['subject'];
    
    if (_activeQuestions.isEmpty) {
      if (unit?.unitExam != null && unit!.unitExam!.questions.isNotEmpty) {
        _activeQuestions = unit.unitExam!.questions;
      } else if (subject?.masteryExam != null && subject!.masteryExam!.questions.isNotEmpty) {
        _activeQuestions = subject.masteryExam!.questions;
      } else {
        _activeQuestions = _fallbackQuestions;
      }
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.grey),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          unit != null ? 'Unit ${unit.unitNumber} Mastery Quiz' : 'General Assessment',
          style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      body: Column(
        children: [
          _buildProgressHeader(unit),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildQuestionCard(),
                  const SizedBox(height: 32),
                  _buildNavigationControls(unit),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressHeader(Unit? unit) {
    double progress = (_currentQuestionIndex + 1) / _activeQuestions.length;
    return Container(
      padding: const EdgeInsets.all(24),
      color: Theme.of(context).cardTheme.color,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(unit?.title.toUpperCase() ?? 'ASSESSMENT', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary, letterSpacing: 1.2), maxLines: 1, overflow: TextOverflow.ellipsis),
                Text('Question ${_currentQuestionIndex + 1} of ${_activeQuestions.length}', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text('${(progress * 100).toInt()}%', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
        ],

      ),
    );
  }

  Widget _buildQuestionCard() {
    final question = _activeQuestions[_currentQuestionIndex];
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(32)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (question.type == QuestionType.essay)
             const Text('ESSAY QUESTION', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary, fontSize: 12, letterSpacing: 1.2)),
          if (question.type == QuestionType.essay)
             const SizedBox(height: 12),
          Text(question.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
          const SizedBox(height: 32),
          if (question.type == QuestionType.multipleChoice || question.type == QuestionType.trueFalse)
            ...List.generate(
              question.options.length,
              (index) => _buildOption(index, question.options[index], question.type),
            ),
          if (question.type == QuestionType.essay)
            _buildEssayInput(),
        ],
      ),
    );
  }

  Widget _buildEssayInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        TextField(
          controller: _essayController,
          maxLines: 8,
          decoration: InputDecoration(
            hintText: 'Type your comprehensive response here...',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Theme.of(context).dividerColor)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: AppColors.primary, width: 2)),
          ),
          onChanged: (val) => setState(() => _essayResponse = val),
        ),
        const SizedBox(height: 8),
        Text('Word Count: ${_essayResponse.trim().isEmpty ? 0 : _essayResponse.trim().split(RegExp(r'\\s+')).length} / 500', style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildOption(int index, String text, QuestionType type) {
    final isSelected = _selectedOption == index;
    if (type == QuestionType.trueFalse) {
      return GestureDetector(
        onTap: () => setState(() => _selectedOption = index),
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Theme.of(context).brightness == Brightness.light ? Colors.grey.shade50 : Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isSelected ? AppColors.primary : Theme.of(context).dividerColor, width: 2),
          ),
          child: Center(
            child: Text(
              text, 
              style: TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.bold, 
                color: isSelected ? Colors.white : Theme.of(context).colorScheme.onSurface
              )
            )
          ),
        ),
      );
    }
    
    return GestureDetector(
      onTap: () => setState(() => _selectedOption = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.05) : Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? AppColors.primary : Theme.of(context).dividerColor, width: isSelected ? 2 : 1),
        ),
        child: Row(
          children: [
            Icon(isSelected ? Icons.check_circle : Icons.circle_outlined, color: isSelected ? AppColors.primary : Colors.grey),
            const SizedBox(width: 16),
            Expanded(child: Text(text, style: TextStyle(color: Theme.of(context).colorScheme.onSurface))),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationControls(Unit? unit) {
    final bool isLastQuestion = _currentQuestionIndex == _activeQuestions.length - 1;
    final question = _activeQuestions[_currentQuestionIndex];
    
    bool isAnswered = false;
    if (question.type == QuestionType.essay) {
      isAnswered = _essayResponse.trim().isNotEmpty;
    } else {
      isAnswered = _selectedOption != -1;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (_currentQuestionIndex > 0)
          TextButton(onPressed: () {
            setState(() {
              _currentQuestionIndex--;
              _selectedOption = -1;
              _essayResponse = '';
              _essayController.clear();
            });
          }, child: const Text('Previous')),
        if (_currentQuestionIndex == 0)
          const SizedBox(width: 80), // Spacer placeholder
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.flag_outlined, size: 18),
          label: const Text('Flag'),
          style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
        ),
        ElevatedButton(
          onPressed: isAnswered
              ? () {
                  if (question.type != QuestionType.essay && _selectedOption == question.correctOptionIndex) {
                    _correctAnswers++;
                  } else if (question.type == QuestionType.essay) {
                    _correctAnswers++; // Auto-grant points for answering essay for demo
                  }
                  
                  if (isLastQuestion) {
                    _finishQuiz(unit);
                  } else {
                    setState(() {
                      _currentQuestionIndex++;
                      _selectedOption = -1;
                      _essayResponse = '';
                      _essayController.clear();
                    });
                  }
                }
              : null,

          child: Text(isLastQuestion ? 'Finish' : 'Next'),
        ),
      ],
    );
  }

  void _finishQuiz(Unit? unit) {
    final double finalScore = _activeQuestions.isEmpty
        ? 0.0
        : _correctAnswers / _activeQuestions.length;

    if (unit != null) {
      final rawArgs = ModalRoute.of(context)!.settings.arguments;
      Subject? subject;
      if (rawArgs is Map<String, dynamic>) {
        subject = rawArgs['subject'] as Subject?;
      }

      // Award XP based on score
      final int xpGained = (finalScore * 200).toInt();
      Provider.of<GamificationProvider>(context, listen: false).addXp(xpGained);

      if (subject != null && finalScore >= 0.7) {
        Provider.of<CourseProvider>(context, listen: false)
            .completeUnit(subject.id, unit.unitNumber);
      }

      Navigator.pushReplacementNamed(context, '/exam-results', arguments: {
        'unit': unit,
        'subject': subject,
        'score': finalScore,
      });
    } else {
      Navigator.pop(context);
    }
  }

}
