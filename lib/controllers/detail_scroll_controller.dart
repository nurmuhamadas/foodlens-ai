import 'package:flutter/widgets.dart';

class DetailScrollController extends ChangeNotifier {
  bool _isScrolled = false;

  bool get isScrolled => _isScrolled;

  void updateScrollPosition(double offset) {
    if (offset > 300 && !_isScrolled) {
      _isScrolled = true;
      notifyListeners();
    } else if (offset <= 300 && _isScrolled) {
      _isScrolled = false;
      notifyListeners();
    }
  }
}
