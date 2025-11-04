import 'dart:async';
import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'buy_renew_dsc_state.dart';

class BuyRenewDscViewModel extends StateNotifier<BuyRenewDscState> {
  final NavigationService navigationService;
  Timer? _otpTimer;

  BuyRenewDscViewModel(this.navigationService)
      : super(const BuyRenewDscState());

  @override
  void dispose() {
    _otpTimer?.cancel();
    super.dispose();
  }

  /// Updates mobile number and triggers form validation
  void updateMobile(String mobile) {
    state = state.copyWith(mobile: mobile);
    _validateForm();
  }

  /// Toggles the "belongs to me" checkbox and revalidates form
  void toggleBelongsToMe() {
    state = state.copyWith(isBelongsToMe: !(state.isBelongsToMe));
    _validateForm();
  }

  /// Updates OTP value in state
  void updateOtp(String otp) {
    state = state.copyWith(otp: otp, isOtpValid: true);
  }

  /// Clears any existing error in the state
  void clearError() {
    state = state.copyWith(error: null);
  }

  /// Validates if form is ready for OTP request
  void _validateForm() {
    final isMobileValid = MobileValidator.isValid(state.mobile);
    final isFormValid = isMobileValid && state.isBelongsToMe;
    state = state.copyWith(isFormValid: isFormValid);
  }

  /// Starts the OTP countdown timer
  void startOtpTimer() {
    _otpTimer?.cancel();
    state = state.copyWith(secondsRemaining: 30);

    _otpTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final updated = state.secondsRemaining - 1;

      if (updated <= 0) {
        _otpTimer?.cancel();
        state = state.copyWith(secondsRemaining: 0);
      } else {
        state = state.copyWith(secondsRemaining: updated);
      }
    });
  }

  /// Manually stops the OTP countdown
  void stopOtpTimer() {
    _otpTimer?.cancel();
    state = state.copyWith(secondsRemaining: 0);
  }

  /// Handles OTP request logic
  Future<void> handleGetOtp() async {
    if (!state.isFormValid) return;

    try {
      state = state.copyWith(isLoading: true);

      // TODO: Implement API call to send OTP here
      // await _getOtpUseCase.execute(state.mobile);

      startOtpTimer();
      goToNextStep();
    } catch (error) {
      state = state.copyWith(error: error.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  /// Handles navigation back based on current step
  void handleBack() {
    if (state.currentStep > 1) {
      goToPreviousStep();
    } else {
      navigationService.goBack();
    }
  }

  /// Navigates user to mobile number input step
  void handleMobileNumberEdit() {
    print('handleMobileNumberEdit');
    clearError();
    state = state.copyWith(otp: '');
    goToStep(1);
  }

  /// Navigates to the next step
  void goToNextStep() {
    if (state.currentStep < state.totalSteps) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  /// Navigates to the previous step
  void goToPreviousStep() {
    if (state.currentStep > 1) {
      state = state.copyWith(currentStep: state.currentStep - 1, otp: '');
    }
  }

  /// Navigates to a specific step
  void goToStep(int step) {
    if (step >= 1 && step <= state.totalSteps) {
      state = state.copyWith(currentStep: step);
    }
  }

  /// Resets the entire state and cancels any timers
  void reset() {
    _otpTimer?.cancel();
    state = const BuyRenewDscState();
  }

  /// Handles OTP resend logic and restarts the timer
  Future<void> resendOtp() async {
    if (state.mobile.isNotEmpty) {
      try {
        state = state.copyWith(isLoading: true);

        // TODO: Implement resend OTP use case here
        // await _resendOtpUseCase.execute(state.mobile);

        startOtpTimer();
      } catch (error) {
        state = state.copyWith(error: error.toString());
      } finally {
        state = state.copyWith(isLoading: false);
      }
    }
  }

  void validateAndProceed() {
    // Validate OTP
    final isOtpValid = state.otp == '1234';
    state = state.copyWith(isOtpValid: isOtpValid);

    if (isOtpValid) {
      // TODO: Implement API call to send OTP here
      // await _getOtpUseCase.execute(state.mobile);

      startOtpTimer();
      goToNextStep();
    }
  }

  void handleProceedToPayment() {}
}
