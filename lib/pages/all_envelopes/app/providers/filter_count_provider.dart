import 'package:state_notifier/state_notifier.dart';

class CountNotifier extends StateNotifier<int> {
  CountNotifier() : super(0); // Initial count is 0

  void increment() {
    state++;
  }

  void decrement() {
    state--;
  }

  void reset() {
    state = 0;
  }
}
