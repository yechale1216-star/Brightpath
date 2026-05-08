import 'package:flutter/material.dart';
import '../domain/models.dart';
import 'course_service.dart';

class CourseProvider extends ChangeNotifier {
  final CourseService _courseService = CourseService();
  List<Subject> _enrolledSubjects = [];
  List<Subject> _allSubjects = [];
  bool _isLoading = false;

  List<Subject> get enrolledSubjects => _enrolledSubjects;
  List<Subject> get allSubjects => _allSubjects;
  bool get isLoading => _isLoading;

  Future<void> loadSubjects(int grade, StreamType stream) async {
    _isLoading = true;
    notifyListeners();

    _enrolledSubjects = await _courseService.getSubjectsByGrade(grade, stream: stream);
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadAllSubjects() async {
    _isLoading = true;
    notifyListeners();

    _allSubjects = await _courseService.getAllSubjects();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> completeLesson(String subjectId, String unitId, String lessonId) async {
    await _courseService.markLessonAsCompleted(subjectId, unitId, lessonId);
    notifyListeners();
  }

  Future<void> addLesson(String subjectId, String unitId, Lesson lesson) async {
    await _courseService.addLesson(subjectId, unitId, lesson);
    notifyListeners();
  }

  Future<void> updateUnitQuiz(String subjectId, String unitId, List<Question> questions) async {
    await _courseService.updateUnitQuiz(subjectId, unitId, questions);
    notifyListeners();
  }

  Future<void> addSubject(Subject subject) async {
    await _courseService.addSubject(subject);
    await loadAllSubjects();
    notifyListeners();
  }

  Future<void> deleteSubject(String id) async {
    await _courseService.deleteSubject(id);
    await loadAllSubjects();
    notifyListeners();
  }

  Future<void> addUnit(String subjectId, Unit unit) async {
    await _courseService.addUnit(subjectId, unit);
    await loadAllSubjects();
    notifyListeners();
  }

  Future<void> deleteUnit(String subjectId, String unitId) async {
    await _courseService.deleteUnit(subjectId, unitId);
    await loadAllSubjects();
    notifyListeners();
  }

  Future<void> completeUnit(String subjectId, int unitNumber) async {
    // Logic to mark unit as mastered, maybe update streaks etc.
    notifyListeners();
  }

  double get overallProgress {
    if (_enrolledSubjects.isEmpty) return 0;
    double total = 0;
    for (var s in _enrolledSubjects) {
      total += s.progress;
    }
    return total / _enrolledSubjects.length;
  }
}
