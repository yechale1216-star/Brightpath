import 'package:flutter/material.dart';
import '../presentation/widgets/app_drawer.dart';
import '../domain/models.dart';

class UserProvider extends ChangeNotifier {
  UserRole _role = UserRole.student;
  int _grade = 12;
  StreamType _stream = StreamType.natural;
  ThemeMode _themeMode = ThemeMode.system;
  String _name = 'Abebe Bikila';

  UserRole get role => _role;
  int get grade => _grade;
  StreamType get stream => _stream;
  String get name => _name;
  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  void setRole(UserRole role) {
    _role = role;
    notifyListeners();
  }

  void setGrade(int grade) {
    _grade = grade;
    if (grade < 11) {
      _stream = StreamType.none;
    } else if (_stream == StreamType.none) {
      // Default to natural if moving to 11/12 and no stream selected
      _stream = StreamType.natural;
    }
    notifyListeners();
  }


  void setStream(StreamType stream) {
    _stream = stream;
    notifyListeners();
  }

  void setName(String name) {
    _name = name;
    notifyListeners();
  }
}
