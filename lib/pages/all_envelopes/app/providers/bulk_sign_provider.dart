import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class BulkSignProvider with ChangeNotifier {
  bool _value = false;

  bool get value => _value;

  void toggleValue() {
    _value = !_value;
    notifyListeners();
  }

  void setValue(bool newValue) {
    _value = newValue;
    notifyListeners();
  }

  final bulkSignProvider = StateProvider<bool>((ref) {
  return true; // Initial value
});
}