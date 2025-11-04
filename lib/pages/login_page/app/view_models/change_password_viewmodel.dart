import 'package:em_signer_flutter/commons/domain/entities/login_entity.dart';
import 'package:em_signer_flutter/pages/login_page/app/providers/login_page_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/usecases/get_password_setttings_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../commons/components/snackbar/app/views/error_snackbar_widget.dart';
import '../../../../commons/components/snackbar/app/views/success_snackbar_widget.dart';
import '../../../../commons/components/textfield/domain/entities/validation_message_entity.dart';
import '../../../../commons/constants/app_colors.dart';
import '../../../../commons/constants/app_icons.dart';
import '../../domain/usecases/change_password_while_login_usecase.dart';
import 'change_while_loginpassword_state.dart';

class ChangePasswordWhileLoginViewmodel
    extends StateNotifier<ChangeWhileLoginpasswordState> {
  final GetPasswordSettingUsecase _getPasswordSettingUsecase;
  final Changepasswordwhileloginusecase _changePasswordUsecase;
  static List<ValidationMessage>? validationMessages = [];

  ChangePasswordWhileLoginViewmodel(
      this._getPasswordSettingUsecase, this._changePasswordUsecase)
      : super(ChangeWhileLoginpasswordState(
            email: '',
            newPassword: '',
            confirmPassword: '',
            isvalidNewpassword: false,
            validationMessages: [],
            isLoading: false));

  Future<void> fetchPasswordSettings(
      String emailid, BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      final result = await _getPasswordSettingUsecase.call(emailid);
      if (result != null) {
        state =
            state.copyWith(passwordSettingsEntity: result, isLoading: false);
        validateEnteredText(state.newPassword);
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
      // ScaffoldMessenger.of(context).showSnackBar(snackBar)
    }
  }

  void validateEnteredText(String password) {
    final List<ValidationMessage> validationMessages = [];
    final bool isEmpty = password.isEmpty;

    // Determine the color based on the state
    Color getColor(bool isValid) {
      if (isEmpty) {
        return AppColors.brandNeutral600;
      } else if (isValid) {
        return AppColors.stateGreen700;
      } else {
        return AppColors.stateRed700;
      }
    }

    // Minimum 5 characters in length
    final minLengthError = password.length < 5;

    validationMessages.add(ValidationMessage(
      'Minimum ${state.passwordSettingsEntity?.pwdMinCharacters ?? 5} characters in length',
      isEmpty
          ? AppIcons.infoIcon
          : (minLengthError ? AppIcons.closeIcon : AppIcons.checkIcon),
      isValid: !minLengthError && !isEmpty,
      color: getColor(!minLengthError && !isEmpty),
    ));

    // Maximum 15 characters in length
    final maxLengthError = password.length > 15;
    validationMessages.add(ValidationMessage(
      'Maximum ${state.passwordSettingsEntity!.pwdMaxCharacters ?? 15} characters in length',
      isEmpty
          ? AppIcons.infoIcon
          : (maxLengthError ? AppIcons.closeIcon : AppIcons.checkIcon),
      isValid: !maxLengthError && !isEmpty,
      color: getColor(!maxLengthError && !isEmpty),
    ));

    // At least 1 uppercase charactercase
    //if(state.passwordSettingsEntity?.isPwdUppercase??false)
    bool upperCaseError = false;

    if (state.passwordSettingsEntity?.isPwdUppercase ?? false) {
      upperCaseError = !RegExp(r'[A-Z]').hasMatch(password);

      validationMessages.add(ValidationMessage(
        'Has atleast 1 upper case character(A-Z)',
        isEmpty
            ? AppIcons.infoIcon
            : (upperCaseError ? AppIcons.closeIcon : AppIcons.checkIcon),
        isValid: !upperCaseError && !isEmpty,
        color: getColor(!upperCaseError && !isEmpty),
      ));
    }
    // At least 1 lowercase character
    bool lowerCaseError = false;
    if (state.passwordSettingsEntity?.isPwdLowercase ?? false) {
      lowerCaseError = !RegExp(r'[a-z]').hasMatch(password);
      validationMessages.add(ValidationMessage(
        'Has atleast 1 lower case character(a-z)',
        isEmpty
            ? AppIcons.infoIcon
            : (lowerCaseError ? AppIcons.closeIcon : AppIcons.checkIcon),
        isValid: !lowerCaseError && !isEmpty,
        color: getColor(!lowerCaseError && !isEmpty),
      ));
    }
    // At least 1 number
    bool numberError = false;
    if (state.passwordSettingsEntity?.isPwdNumbers ?? false) {
      numberError = !RegExp(r'\d').hasMatch(password);

      validationMessages.add(ValidationMessage(
        'Has atleast 1 number [0-9]',
        isEmpty
            ? AppIcons.infoIcon
            : (numberError ? AppIcons.closeIcon : AppIcons.checkIcon),
        isValid: !numberError && !isEmpty,
        color: getColor(!numberError && !isEmpty),
      ));
    }
    // At least 1 symbol
    bool symbolError = false;
    if (state.passwordSettingsEntity?.isPwdSpecialCharacters ?? false) {
      symbolError = !RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password);
      validationMessages.add(ValidationMessage(
        'Has atleast 1 symbol',
        isEmpty
            ? AppIcons.infoIcon
            : (symbolError ? AppIcons.closeIcon : AppIcons.checkIcon),
        isValid: !symbolError && !isEmpty,
        color: getColor(!symbolError && !isEmpty),
      ));
    }

    state = state.copyWith(
        validationMessages: validationMessages,
        isvalidNewpassword: !(maxLengthError ||
            symbolError ||
            numberError ||
            lowerCaseError ||
            upperCaseError ||
            isEmpty));
  }

  void updateNewPassword(String newPassword) {
    state = state.copyWith(newPassword: newPassword);
  }

  String getNewPassword() {
    return state.newPassword ?? '';
  }

  void updateConfirmPassword(String confirmPassword) {
    state = state.copyWith(confirmPassword: confirmPassword);
  }

  Future<void> submitChangepwdRequest(
      WidgetRef ref, BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      LoginEntity loginEntity = ref.watch(loginPageProvider).loginEntity;
      final data1 = await _changePasswordUsecase.call(
          loginEntity.emailId!, loginEntity.password!, state.newPassword);
      if (data1.isSuccess) {
        final successSnackbar = SuccessSnackbarWidget(
          message: data1.messages![0],
          duration: const Duration(seconds: 3),
        );

        ScaffoldMessenger.of(context)
            .showSnackBar(successSnackbar.createSnackBar());
        context.pushNamed('LoginPage');

        state = state.copyWith(isLoading: false, isFormValid: false);
      } else {
        clearState();
        final errorSnackbar = ErrorSnackbarWidget(
          message: data1.messages!.first,
          duration: const Duration(seconds: 3),
        );

        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  void clearState() {
    state = ChangeWhileLoginpasswordState(
      email: state.email,
      newPassword: '',
      confirmPassword: '',
      isvalidNewpassword: false,
      validationMessages: [],
      isLoading: false,
      passwordSettingsEntity: state.passwordSettingsEntity,
    ); // Reset to the initial state
    validateEnteredText("");
  }

  void validateConfirmPassword(String confirmPassword) {
    state = state.copyWith(
        confirmPassword: confirmPassword, isFormValid: state.isFormValid);
  }

  bool isFormValid() {
    return state.isFormValid;
  }

  List<ValidationMessage>? isConfirmPasswordValid() {
    final List<ValidationMessage> validationMessages = [];
    final bool isEmpty = state.confirmPassword.isEmpty;

    // Determine the color based on the state
    Color getColor(bool isValid) {
      return AppColors.stateRed600;
    }

    final matchError = state.newPassword == state.confirmPassword;
    validationMessages.add(ValidationMessage(
      'Confirm password and new password should be same.',
      AppIcons.infoIcon,
      color: getColor(!matchError && !isEmpty),
    ));
    if (matchError) {
      return null;
    } else {
      return validationMessages;
    }
  }
}
