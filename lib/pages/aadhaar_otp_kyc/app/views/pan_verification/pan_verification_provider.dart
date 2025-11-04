import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'pan_verification_state.dart';
import 'pan_verification_viewmodel.dart';

final panVerificationProvider =
    StateNotifierProvider<PanVerificationViewModel, PanVerificationState>(
  (ref) => PanVerificationViewModel(ref),
);
