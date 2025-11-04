  import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
  import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/authenticate_for_esign/authenticate_for_esign_state.dart';
  import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/authenticate_for_esign/widgets/signing_completed_buttom_sheet.dart';
  import 'package:em_signer_flutter/pages/sign_pending_requests/domain/usecases/get_signed_document_usecase.dart';
  import 'package:flutter_riverpod/flutter_riverpod.dart';

  class AuthenticateForEsignViewmodel
      extends StateNotifier<AuthenticateForEsignState> {
    final Ref ref;
    final NavigationService navigationService;
    final GetSignedDocumentUsecase getSignedDocumentUsecase;
    AuthenticateForEsignViewmodel(
        this.ref, this.navigationService, this.getSignedDocumentUsecase)
        : super(const AuthenticateForEsignState()) {
      initialize();
    }

    Future<void> initialize() async {
      // Initialize any necessary data or state
      state = state.copyWith(isLoading: true);
      await Future.delayed(const Duration(milliseconds: 500));
      state = state.copyWith(
        isLoading: false,
        kycId: '123456789',
        aspName: 'Class 3 - General 2 years',
        transactionId: '1234567890',
        username: 'Rajiv Kakati',
      );
    }

    void updateKycPin(String kycPin) {
      state = state.copyWith(kycPin: kycPin);
    }

    void updateCertificatePassword(String password) {
      state = state.copyWith(certificatePassword: password);
    }

    void toggleReadMore() {
      state = state.copyWith(isReadMoreActive: !state.isReadMoreActive);
    }

    void toggleCertificatePasswordVisibility() {
      state = state.copyWith(
          isCertificatePasswordHidden: !state.isCertificatePasswordHidden);
    }

    void toggleKycPinVisibility() {
      state = state.copyWith(isKycPinHidden: !state.isKycPinHidden);
    }

    void toggleDeviceCertificateUsage() {
      state = state.copyWith(
        isUsingDeviceCertificate: !state.isUsingDeviceCertificate,
        certificatePasswordError: '',
        kycPinError: '',
        kycPin: '',
        certificatePassword: '',
      );
    }

    void toggleIsAgreeed() {
      state = state.copyWith(isAgreed: !state.isAgreed);
    }

    void updateCertificateName(String text) {
      state = state.copyWith(selectedCertificate: text);
    }

    bool get canProceed {
      return state.isAgreed &&
          state.selectedCertificate.isNotEmpty &&
        (state.isUsingDeviceCertificate ? state.certificatePassword.length == 6
            : state.kycPin.length == 4) &&
          !state.isLoading;
    }

    void onProceed() {
      navigationService.openBottomSheet(
        SigningCompletedButtomSheet(
          onButtonPressed: () async {
            navigationService.goBack();
            // Simulate fetching signed documents
            List<String> signedDocuments = await getSignedDocumentUsecase.call(
              '1234567890',
            );
            state = state.copyWith(
              isSingingCompleted: true,
              signedDocuments: signedDocuments,
              certificateId: 'CERT-1234567890',
            );
          },
          txnId: '7Xr7Xr&Xr&Xr',
        ),
        enableTapToClose: false,
      );
    }

    void handleBack() {
      if (state.isSingingCompleted) {
        navigationService.goBack();
      } else {
        navigationService.goBack();
      }
    }

    void handlePageDown() {
      // @Todo: Implement logic to page down the signed document
    }

    void handleMerge() {
      // @Todo: Implement logic to merge the signed document
    }

    void handleDocPreviewDone() {
      navigationService.replaceWith('/home');
    }

    void handleDelete() {
      // @Todo: Implement logic to delete the signed document
    }
  }
