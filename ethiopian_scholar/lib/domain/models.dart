import 'package:flutter/material.dart';

enum StreamType { natural, social, none }
enum ContentType { video, notes, quiz }
enum InspirationType { quote, tip, progress, challenge, highlight }

class Exam {
  final String id;
  final String title;
  final String description;
  final int timeLimitMinutes;
  final double passingScorePercentage;
  final List<Question> questions;

  Exam({
    required this.id,
    required this.title,
    this.description = '',
    required this.timeLimitMinutes,
    required this.passingScorePercentage,
    required this.questions,
  });
}


class Grade {
  final int number;
  final List<Subject> subjects;

  Grade({required this.number, required this.subjects});
}

class Subject {
  final String id;
  final String name;
  final String bannerUrl;
  final String description;
  final Color primaryColor;
  final List<Unit> units;
  final StreamType? stream;
  final int grade;
  Exam? masteryExam;

  Subject({
    required this.id,
    required this.name,
    required this.bannerUrl,
    required this.description,
    required this.primaryColor,
    required this.units,
    this.stream,
    required this.grade,
    this.masteryExam,
  });

  double get progress {
    if (units.isEmpty) return 0;
    double totalProgress = 0;
    for (var unit in units) {
      totalProgress += unit.progress;
    }
    return totalProgress / units.length;
  }
}

class Unit {
  final String id;
  final int unitNumber;
  final String title;
  final String thumbnailUrl;
  final String description;
  final List<Lesson> lessons;
  Exam? unitExam;

  Unit({
    required this.id,
    required this.unitNumber,
    required this.title,
    required this.thumbnailUrl,
    required this.description,
    required this.lessons,
    this.unitExam,
  });



  double get progress {
    if (lessons.isEmpty) return 0;
    int completed = lessons.where((l) => l.isCompleted).length;
    return completed / lessons.length;
  }
}

class LessonContent {
  final String id;
  final ContentType type;
  final String title;
  final int orderIndex;

  final VideoItem? video;
  final String? notes;
  final Exam? quiz;

  LessonContent({
    required this.id,
    required this.type,
    required this.title,
    required this.orderIndex,
    this.video,
    this.notes,
    this.quiz,
  });
}

class VideoItem {
  final String url;
  final String title;
  final int durationSeconds;

  VideoItem({required this.url, required this.title, this.durationSeconds = 0});
}

class Lesson {
  final String id;
  final String title;
  final String videoUrl;
  final String notes;
  Exam? quiz;
  bool isCompleted;
  final List<LessonContent> contents;
  final bool isDraft;

  Lesson({
    required this.id,
    required this.title,
    required this.videoUrl,
    required this.notes,
    this.quiz,
    this.isCompleted = false,
    this.contents = const [],
    this.isDraft = true,
  });
}

enum QuestionType { multipleChoice, trueFalse, essay }

class Question {
  final String text;
  final List<String> options;
  final int correctOptionIndex;
  final QuestionType type;

  Question({
    required this.text,
    this.options = const [],
    this.correctOptionIndex = -1,
    this.type = QuestionType.multipleChoice,
  });
}

class InspirationSlide {
  final String id;
  final InspirationType type;
  final String title;
  final String text;
  final String? author;
  final String? imageUrl;
  final String? ctaLabel;
  final String? route;
  final int priority;
  final Map<String, dynamic>? metadata;

  InspirationSlide({
    required this.id,
    required this.type,
    required this.title,
    required this.text,
    this.author,
    this.imageUrl,
    this.ctaLabel,
    this.route,
    this.priority = 10,
    this.metadata,
  });
}
