import 'dart:math';

import 'package:em_signer_flutter/commons/components/video_verification/widget/video_consent_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/viewmodels/aadhar_ekyc_offline_xml_state.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/mobile_verification/mobile_verification_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/setup_credentials/setup_credentials_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AadharEkycOfflineXmlViewmodel
    extends StateNotifier<AadharEkycOfflineXmlState>
    with ResettableNotifier<AadharEkycOfflineXmlState> {
  Ref ref;
  final NavigationService navigationService;

  AadharEkycOfflineXmlViewmodel({
    required this.ref,
    required this.navigationService,
  }) : super(const AadharEkycOfflineXmlState()) {
    print('Creating new DocInitViewModel instance');
  }

  @override
  reset() {
    state = const AadharEkycOfflineXmlState();
  }

  void goToNextStep() async {
    if (state.currentStep < state.totalSteps) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void goToPreviousStep() {
    if (state.currentStep > 1) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    } else {
      navigationService.go('/home');
    }
  }

  void goToStep(int step) {
    state = state.copyWith(currentStep: step);
  }

  bool isCurrentStepValid() {
    switch (state.currentStep) {
      case 1:
        return ref
            .read(setupCredentialsProvider.notifier)
            .isSetupCredentialsValid();
      case 2:
        return ref
            .read(mobileVerificationProvider.notifier)
            .isMobileVerificationValid();
      case 3:
      // return hasParticipants();
      default:
        return true;
    }
  }

  void openVideoConsentBottomSheet() {
    navigationService.openBottomSheet(
      VideoConsentBottomSheet(
        onVideoSubmit: () {
          final context = navigationService.navigatorKey.currentContext;
          if (context != null) {
            context.push('/kyc-application');
            context.pop(true);
            context.pop(true);
          }
        },
      ),
    );
  }
}
