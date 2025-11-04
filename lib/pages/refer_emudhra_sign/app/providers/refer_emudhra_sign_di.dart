import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/viewmodels/refer_emudhra_sign_states.dart';
import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/viewmodels/refer_emudhra_sign_viewmodels.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final referEmudhraSignProvider =
    StateNotifierProvider<ReferEmudhraSignViewmodels, ReferEmudhraSignStates>(
        (ref) {
  return ReferEmudhraSignViewmodels();
});
