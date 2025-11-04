import 'package:em_signer_flutter/pages/enable_t_otp/app/viewmodels/enable_t_otp_state.dart';
import 'package:em_signer_flutter/pages/enable_t_otp/app/viewmodels/enable_t_otp_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final enableTOtpProvider = StateNotifierProvider<EnableTOtpViewModel, EnableTOtpState>(
  (ref) => EnableTOtpViewModel(),
);