
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DateNotifier extends StateNotifier<DateTime> {
  DateNotifier() : super(DateTime.now()); // Default to current date

  // Update the selected date
  void setSelectedDate(DateTime newDate) {
    state = newDate;
  }
}