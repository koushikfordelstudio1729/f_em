import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/success_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/validation_message_entity.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/usecases/change_password_usecase.dart';

import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/account_details_viewmodels/change_password_state.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/account_details_widgets/change_pasword_form_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/usecases/get_password_setttings_usecase.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChangePasswordValidationViewmodel
    extends StateNotifier<ChangePasswordState> {
  final GetPasswordSettingUsecase _getPasswordSettingUsecase;
  final ChangePasswordUsecase _changePasswordUsecase;

  ChangePasswordValidationViewmodel(
      this._getPasswordSettingUsecase, this._changePasswordUsecase)
      : super(ChangePasswordState(
            validationMessages: [],
            currentPassword: '',
            newPassword: '',
            confirmPassword: '',
            isformvalid: false,
            passwordSettingsEntity: null));

  navigateToChangePasswordPage(
    BuildContext context,
  ) {
    openCustomBottomSheet(
        context: context,
        child: const ChangePaswordFormWidget(),
        enableSwipeDownToClose: false,
        enableTapToClose: false,
        isFlexible: false);
  }

  void validateText(String password) {
    List<ValidationMessage> validationMessages = [];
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

  void updateCurrentPassword(String currentPassword) {
    state = state.copyWith(
        currentPassword: currentPassword, isFormValid: state.isFormValid);
  }

  void updateConfirmPassword(String confirmPassword) {
    state = state.copyWith(
        confirmPassword: confirmPassword, isFormValid: state.isFormValid);
  }

  void updateNewPassword(String newPassword) {
    state = state.copyWith(
        newPassword: newPassword, isFormValid: state.isFormValid);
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

  List<ValidationMessage>? getCurrentNewPwdValidationMsg() {
    final List<ValidationMessage> validationMessages = [];
    validationMessages.add(ValidationMessage(
      'New password shouldn\'t match with old password',
      AppIcons.infoIcon,
      color: AppColors.stateRed600,
    ));

    return validationMessages;
  }

  bool isFormValid() {
    return state.isFormValid;
  }

  Future<void> fetchPasswordSettings(
      WidgetRef ref, BuildContext context, bool isFrominside) async {
    state = state.copyWith(isLoading: true);
    if (isFrominside) navigateToChangePasswordPage(context);
    try {
      final data = await _getPasswordSettingUsecase
          .call(ref.watch(authProvider).user!.email!);
      state = state.copyWith(
        isLoading: false,
        passwordSettingsEntity: data,
      );
      validateText("");
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> submitChangepwdRequest(
      WidgetRef ref, BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      final data1 = await _changePasswordUsecase.call(
          email: ref.watch(authProvider).user!.email!,
          currentPassword: state.currentPassword,
          newPassword: state.newPassword);
      if (data1.isSuccess) {
        final successSnackbar = SuccessSnackbarWidget(
          message: data1.messages.first,
          duration: const Duration(seconds: 3),
        );

        ScaffoldMessenger.of(context)
            .showSnackBar(successSnackbar.createSnackBar());
        state = state.copyWith(isLoading: false, isFormValid: false);
        Navigator.pop(context);
      } else {
        clearState();
        final errorSnackbar = ErrorSnackbarWidget(
          message: data1.messages.first,
          duration: const Duration(seconds: 3),
        );

        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
      // print("here is data ${data1}");

      // validateText('');
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  void clearState() {
    state = ChangePasswordState(
        validationMessages: [],
        currentPassword: '',
        newPassword: '',
        confirmPassword: '',
        isformvalid: false,
        passwordSettingsEntity:
            state.passwordSettingsEntity); // Reset to the initial state
    validateText("");
  }

  void showSnackbarAboveBottomSheet(BuildContext rootContext, bool status) {
    // Show Success or Failure Snackbar
    ScaffoldMessenger.of(rootContext).showSnackBar(
      SnackBar(
        content: status
            ? const SuccessSnackbarWidget(
                message: "Password changed successfully!",
              ).createSnackBar()
            : Text("Failed to change password"),
        backgroundColor: status ? Colors.green : Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
