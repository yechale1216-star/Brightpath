import 'package:flutter/material.dart';
import '../domain/models.dart';

class InspirationProvider extends ChangeNotifier {
  List<InspirationSlide> _slides = [];
  bool _isLoading = false;

  List<InspirationSlide> get slides => _slides;
  bool get isLoading => _isLoading;

  void loadSlides() {
    if (_slides.isNotEmpty) return; // Prevent double loading for mock
    _isLoading = true;
    notifyListeners();

    // Mocking a backend fetch (Firestore/Supabase)
    Future.delayed(const Duration(milliseconds: 500), () {
      _slides = [
        InspirationSlide(
          id: '1',
          type: InspirationType.quote,
          title: 'DAILY MOTIVATION',
          text: 'Consistency beats motivation every single time. Keep pushing!',
          author: 'BrightPath Academy',
          imageUrl: 'https://images.unsplash.com/photo-1519389950473-47ba0277781c',
          priority: 1,
        ),
        InspirationSlide(
          id: '2',
          type: InspirationType.tip,
          title: 'STUDY SMART',
          text: 'Try the Pomodoro technique: 25 mins of focused study, 5 mins break.',
          imageUrl: 'https://images.unsplash.com/photo-1434030216411-0b793f4b4173',
          ctaLabel: 'Learn More',
          priority: 2,
        ),
        InspirationSlide(
          id: '3',
          type: InspirationType.progress,
          title: 'YOUR PROGRESS',
          text: 'You have completed 15 lessons this week. You are in the top 5%!',
          metadata: {'percentage': 0.75, 'stat': '+15%'},
          priority: 3,
        ),
        InspirationSlide(
          id: '4',
          type: InspirationType.challenge,
          title: 'DAILY CHALLENGE',
          text: 'Solve 10 Math problems in Calculus to earn a "Limit Breaker" badge.',
          ctaLabel: 'Start Now',
          route: '/quiz',
          priority: 4,
        ),
      ];
      _slides.sort((a, b) => a.priority.compareTo(b.priority));
      _isLoading = false;
      notifyListeners();
    });
  }

  void addSlide(InspirationSlide slide) {
    _slides.add(slide);
    _slides.sort((a, b) => a.priority.compareTo(b.priority));
    notifyListeners();
  }

  void updateSlide(InspirationSlide slide) {
    final index = _slides.indexWhere((s) => s.id == slide.id);
    if (index != -1) {
      _slides[index] = slide;
      _slides.sort((a, b) => a.priority.compareTo(b.priority));
      notifyListeners();
    }
  }

  void deleteSlide(String id) {
    _slides.removeWhere((s) => s.id == id);
    notifyListeners();
  }
}
