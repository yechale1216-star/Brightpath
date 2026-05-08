import '../domain/models.dart';
import '../data/mock_data.dart';

class CourseService {
  static final CourseService _instance = CourseService._internal();
  factory CourseService() => _instance;
  CourseService._internal();

  final List<Subject> _subjects = MockData.getMockSubjects();

  Future<List<Subject>> getAllSubjects() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _subjects;
  }

  Future<List<Subject>> getSubjectsByGrade(int grade, {StreamType? stream}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _subjects.where((s) => s.grade == grade && (stream == null || s.stream == null || s.stream == stream)).toList();
  }

  Future<Subject?> getSubjectById(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      return _subjects.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<Unit?> getUnitById(String subjectId, String unitId) async {
    final subject = await getSubjectById(subjectId);
    if (subject == null) return null;
    try {
      return subject.units.firstWhere((u) => u.id == unitId);
    } catch (_) {
      return null;
    }
  }

  Future<void> markLessonAsCompleted(String subjectId, String unitId, String lessonId) async {
    final unit = await getUnitById(subjectId, unitId);
    if (unit == null) return;
    try {
      final lesson = unit.lessons.firstWhere((l) => l.id == lessonId);
      lesson.isCompleted = true;
    } catch (_) {}
  }

  Future<void> addLesson(String subjectId, String unitId, Lesson lesson) async {
    final unit = await getUnitById(subjectId, unitId);
    if (unit == null) return;
    unit.lessons.add(lesson);
  }

  Future<void> updateUnitQuiz(String subjectId, String unitId, List<Question> questions) async {
    final unit = await getUnitById(subjectId, unitId);
    if (unit == null) return;
    
    unit.unitExam = Exam(
      id: 'exam-${unitId}',
      title: 'Unit Exam',
      timeLimitMinutes: 45,
      passingScorePercentage: 80.0,
      questions: questions,
    );
  }

  Future<void> addSubject(Subject subject) async {
    _subjects.add(subject);
  }

  Future<void> deleteSubject(String id) async {
    _subjects.removeWhere((s) => s.id == id);
  }

  Future<void> addUnit(String subjectId, Unit unit) async {
    final subject = await getSubjectById(subjectId);
    if (subject != null) {
      subject.units.add(unit);
    }
  }

  Future<void> deleteUnit(String subjectId, String unitId) async {
    final subject = await getSubjectById(subjectId);
    if (subject != null) {
      subject.units.removeWhere((u) => u.id == unitId);
    }
  }
}
