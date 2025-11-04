import 'package:riverpod/riverpod.dart';

class StatusNotifier extends StateNotifier<String> {
  // Initialize with the default value
  StatusNotifier() : super("All envelopes");

  // Method to update the status
  void updateStatus(String newStatus) {
    state = newStatus;
  }

  // Method to reset the status back to default
  void resetStatus() {
    state = "All envelopes"; // Reset to the default value
  }
}
