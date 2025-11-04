import 'package:em_signer_flutter/commons/components/textfield/domain/entities/validation_message_entity.dart';

class SetDownloadPasswordState {
  final String password;
  final String confirmPassword;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final List<ValidationMessage> passwordValidationMessages;
  final bool passwordsMatch;
  final bool isLoading;
  final bool isSuccess;
  final String? error;

  SetDownloadPasswordState({
    this.password = '',
    this.confirmPassword = '',
    this.obscurePassword = true,
    this.obscureConfirmPassword = true,
    this.passwordValidationMessages = const [],
    this.passwordsMatch = true,
    this.isLoading = false,
    this.isSuccess = false,
    this.error,
  });

  bool get canSubmit {
    final noErrors = passwordValidationMessages.every((m) => m.isValid);
    return noErrors &&
        passwordsMatch &&
        password.isNotEmpty &&
        confirmPassword.isNotEmpty;
  }

  SetDownloadPasswordState copyWith({
    String? password,
    String? confirmPassword,
    bool? obscurePassword,
    bool? obscureConfirmPassword,
    List<ValidationMessage>? passwordValidationMessages,
    bool? passwordsMatch,
    bool? isLoading,
    bool? isSuccess,
    String? error,
  }) {
    return SetDownloadPasswordState(
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      obscureConfirmPassword:
          obscureConfirmPassword ?? this.obscureConfirmPassword,
      passwordValidationMessages:
          passwordValidationMessages ?? this.passwordValidationMessages,
      passwordsMatch: passwordsMatch ?? this.passwordsMatch,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error,
    );
  }
}
