import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/usecases/download_certificate_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'download_certificate_state.dart';

class DownloadCertificateViewmodel
    extends StateNotifier<DownloadCertificateState>
    with ResettableNotifier<DownloadCertificateState> {
  final DownloadCertificateUseCase _downloadCertificateUseCase;
  final GetCertificateUseCase _getCertificateUseCase;
  final ForgotPasswordUseCase _forgotPasswordUseCase;
  final NavigationService _navigationService;

  DownloadCertificateViewmodel(
    this._downloadCertificateUseCase,
    this._getCertificateUseCase,
    this._forgotPasswordUseCase,
    this._navigationService,
  ) : super(DownloadCertificateState());

  /// Initialize the page by loading certificate details
  Future<void> initializePage(String? certificateId) async {
    if (certificateId == null) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final certificate = await _getCertificateUseCase(certificateId);
      state = state.copyWith(
        isLoading: false,
        certificate: certificate,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// Called when password field changes
  void setPassword(String value) {
    state = state.copyWith(
      password: value,
      isPasswordValid: value.isNotEmpty,
      error: null,
    );
  }

  /// Toggle password visibility
  void togglePasswordVisibility() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  /// Handle certificate download
  Future<void> downloadCertificate() async {
    if (!state.canDownload || state.certificate == null) {
      _navigationService.replaceWith("/home");
    }

    state = state.copyWith(isDownloading: true, error: null);

    try {
      final success = await _downloadCertificateUseCase(
        state.certificate!.id,
        state.password,
      );

      if (success) {
        state = state.copyWith(
          isDownloading: false,
          isSuccess: true,
        );
        _navigationService.replaceWith("/home");
      } else {
        state = state.copyWith(
          isDownloading: false,
          error: 'Failed to download certificate. Please check your password.',
        );
      }
      _navigationService.replaceWith("/home");
    } catch (e) {
      state = state.copyWith(
        isDownloading: false,
        error: 'Download failed: ${e.toString()}',
      );
      _navigationService.replaceWith("/home");
    }
  }

  /// Handle forgot password
  Future<void> handleForgotPassword() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final success = await _forgotPasswordUseCase(state.email);

      state = state.copyWith(isLoading: false);

      if (success) {
        // Success will be handled by showing the bottom sheet in the UI
      } else {
        state = state.copyWith(
          error: 'Failed to send password reset email.',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to send password reset: ${e.toString()}',
      );
    }
  }

  /// Reset success state after showing success dialog
  void resetSuccess() {
    state = state.copyWith(isSuccess: false);
  }

  /// Handle cancel action
  void handleCancel() {
    _navigationService.goBack();
  }

  @override
  void reset() {
    state = DownloadCertificateState();
  }
}
