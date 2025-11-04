import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/password_verification_state.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/usecases/verify_password_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PasswordVerificationViewModel
    extends StateNotifier<PasswordVerificationState> {
  final VerifyPasswordUseCase verifyPasswordUseCase;
  final Ref ref;

  PasswordVerificationViewModel(this.verifyPasswordUseCase, this.ref)
      : super(const PasswordVerificationState());

  Future<bool> verify(String email, String password) async {
    state = state.copyWith(status: PasswordVerificationStatus.loading);
    try {
      final result = await verifyPasswordUseCase.execute(email, password);
      if (result) {
        state = state.copyWith(status: PasswordVerificationStatus.success);
        return true;
      } else {
        state = state.copyWith(
          status: PasswordVerificationStatus.error,
          errorMessage: 'Invalid password',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        status: PasswordVerificationStatus.error,
        errorMessage: e.toString(),
      );
      return false;
    }
  }
}
