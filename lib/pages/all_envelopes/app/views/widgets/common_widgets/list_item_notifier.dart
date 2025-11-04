import 'package:flutter/material.dart';

class ListItemNotifier extends ChangeNotifier{
  bool _showCheckboxes = false;
  final Map<int, bool> _selectedItems = {};

  bool get showCheckboxes => _showCheckboxes;
  Map<int, bool> get selectedItems => _selectedItems;

  void toggleCheckboxVisibility() {
    _showCheckboxes = !_showCheckboxes;
    if (!_showCheckboxes) {
      _selectedItems.clear();
    }
    notifyListeners();
  }

  void toggleItem(int index, bool? value) {
    if (value != null) {
      _selectedItems[index] = value;
      notifyListeners();
    }
  }
}