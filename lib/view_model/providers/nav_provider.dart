import 'package:flutter/material.dart';

class NavProvider extends ChangeNotifier {
  int _currentIndex = 0;
  int _previousIndex = 0;

  int get currentIndex => _currentIndex;
  int get previousIndex => _previousIndex;

  void setIndex(int newIndex) {
    if (_currentIndex != newIndex) {
      _previousIndex = _currentIndex;
      _currentIndex = newIndex;
      notifyListeners();
    }
  }
}
