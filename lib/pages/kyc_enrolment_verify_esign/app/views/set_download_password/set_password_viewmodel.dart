import 'package:em_signer_flutter/commons/components/textfield/domain/entities/validation_message_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/password_validator.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/set_download_password/set_password_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SetDownloadPasswordViewmodel
    extends StateNotifier<SetDownloadPasswordState>
    with ResettableNotifier<SetDownloadPasswordState> {
  final NavigationService _navigationService;

  SetDownloadPasswordViewmodel(
    this._navigationService,
  ) : super(SetDownloadPasswordState());

  /// Called by "Enter password" field's onChanged
  void setPassword(String value) {
    final validationMessages = PasswordValidator.validate(value);
    final passwordsMatch = _checkPasswordsMatch(value, state.confirmPassword);

    state = state.copyWith(
      password: value,
      passwordValidationMessages: validationMessages,
      passwordsMatch: passwordsMatch,
    );
  }

  /// Called by "Re-enter password" field's onChanged
  void setConfirmPassword(String value) {
    final passwordsMatch = _checkPasswordsMatch(state.password, value);

    state = state.copyWith(
      confirmPassword: value,
      passwordsMatch: passwordsMatch,
    );
  }

  /// Toggle the obscure/un-obscure on the "Enter password" field
  void togglePasswordVisibility() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  /// Toggle the obscure/un-obscure on the "Re-enter password" field
  void toggleConfirmPasswordVisibility() {
    state =
        state.copyWith(obscureConfirmPassword: !state.obscureConfirmPassword);
  }

  bool _checkPasswordsMatch(String password, String confirmPassword) {
    return password == confirmPassword;
  }

  /// Submit password (replace with real data-source call later)
  Future<void> submitPassword() async {
    if (!state.canSubmit) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: Replace with actual API call to save password
      await Future.delayed(const Duration(seconds: 1));

      state = state.copyWith(isLoading: false, isSuccess: true);
      
      // Navigate to KYC application page after success
      _navigationService.navigateTo('/kyc-application');
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// Reset success flag after showing success dialog
  void resetSuccess() {
    state = state.copyWith(isSuccess: false);
  }

  @override
  void reset() {
    state = SetDownloadPasswordState();
  }
}
