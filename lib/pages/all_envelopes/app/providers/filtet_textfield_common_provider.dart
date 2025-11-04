import 'package:flutter/material.dart';

class TextFieldValueProvider with ChangeNotifier {
  // Store values in a map based on the filter (e.g., "Initiated by")
  Map<String, String> _fieldValues = {};

  // Get the value for a specific field
  String getValue(String key) => _fieldValues[key] ?? '';

  // Update the value for a specific field
  void updateFieldValue(String key, String newValue) {
    _fieldValues[key] = newValue;
    notifyListeners();
  }
}