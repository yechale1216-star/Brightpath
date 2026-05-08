import 'package:flutter/material.dart';
import '../domain/models.dart';

class MockData {
  static List<Subject> getMockSubjects() {
    return [
      Subject(
        id: 'math-12',
        name: 'Mathematics',
        bannerUrl: 'https://images.unsplash.com/photo-1509228468518-180dd4864904',
        description: 'Mastering the language of the universe from calculus to statistics.',
        primaryColor: Colors.blue,
        grade: 12,
        stream: StreamType.natural,
        units: [
          Unit(
            id: 'math-12-u1',
            unitNumber: 1,
            title: 'Calculus Mastery',
            thumbnailUrl: 'https://images.unsplash.com/photo-1635070041078-e363dbe005cb',
            description: 'Dive deep into the world of limits, derivatives, and the fundamental theorem of calculus.',
            lessons: [

              Lesson(
                id: 'math-12-u1-l1',
                title: 'Introduction to Limits',
                videoUrl: 'https://www.youtube.com/watch?v=SomeId1',
                notes: 'Limits are the foundation of calculus. They describe how a function behaves as it approaches a specific point.',
                quiz: Exam(
                  id: 'math-12-u1-l1-q',
                  title: 'Introduction to Limits Quiz',
                  timeLimitMinutes: 10,
                  passingScorePercentage: 70,
                  questions: [
                    Question(
                      text: 'What is the limit of 1/x as x approaches infinity?',
                      options: ['0', '1', 'Infinity', 'Undefined'],
                      correctOptionIndex: 0,
                    ),
                  ],
                ),
                isCompleted: true,
              ),
              Lesson(
                id: 'math-12-u1-l2',
                title: 'Derivatives and Slopes',
                videoUrl: 'https://www.youtube.com/watch?v=SomeId2',
                notes: 'A derivative is the instantaneous rate of change of a function.',
                quiz: Exam(
                  id: 'math-12-u1-l2-q',
                  title: 'Derivatives Quiz',
                  timeLimitMinutes: 10,
                  passingScorePercentage: 70,
                  questions: [
                    Question(
                      text: 'What is the derivative of x^2?',
                      options: ['x', '2x', '2', 'x^3'],
                      correctOptionIndex: 1,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Unit(
            id: 'math-12-u2',
            unitNumber: 2,
            title: 'Integrals and Area',
            thumbnailUrl: 'https://images.unsplash.com/photo-1636466497217-26a8cbeaf0aa',
            description: 'Explore the concept of integration and its application in calculating areas and volumes.',
            lessons: [],
          ),
        ],
      ),
      Subject(
        id: 'phys-12',
        name: 'Physics',
        bannerUrl: 'https://images.unsplash.com/photo-1636466497217-26a8cbeaf0aa',
        description: 'Explore the fundamental laws that govern our universe.',
        primaryColor: Colors.deepPurple,
        grade: 12,
        stream: StreamType.natural,
        units: [
          Unit(
            id: 'phys-12-u1',
            unitNumber: 1,
            title: 'Quantum Mechanics',
            thumbnailUrl: 'https://images.unsplash.com/photo-1635070041078-e363dbe005cb',
            description: 'Uncover the mysterious behavior of matter and energy at the subatomic level.',
            lessons: [
              Lesson(
                id: 'phys-12-u1-l1',
                title: 'Wave-Particle Duality',
                videoUrl: 'https://www.youtube.com/watch?v=SomeId3',
                notes: 'Light and matter exhibit both wave-like and particle-like properties.',
                quiz: Exam(
                  id: 'phys-12-u1-l1-q',
                  title: 'Wave-Particle Duality Quiz',
                  timeLimitMinutes: 10,
                  passingScorePercentage: 70,
                  questions: [
                    Question(
                      text: 'Who proposed the wave-particle duality of light?',
                      options: ['Newton', 'Einstein', 'de Broglie', 'Planck'],
                      correctOptionIndex: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      Subject(
        id: 'bio-12',
        name: 'Biology',
        bannerUrl: 'https://images.unsplash.com/photo-1530026405186-ed1f139313f8',
        description: 'The study of life, from molecules to ecosystems.',
        primaryColor: Colors.green,
        grade: 12,
        stream: StreamType.natural,
        units: [],
      ),
      Subject(
        id: 'econ-12',
        name: 'Economics',
        bannerUrl: 'https://images.unsplash.com/photo-1518186239717-2e9b69d7b670',
        description: 'Understand how societies manage scarce resources.',
        primaryColor: Colors.orange,
        grade: 12,
        stream: StreamType.social,
        units: [],
      ),
    ];
  }
}
