import 'package:em_signer_flutter/commons/components/payment/widget/payment_successfull_bottomsheet.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/widgets/kyc_application_coustom_buttomSheet.dart';
import 'package:em_signer_flutter/pages/are_you_a_partner/app/viewmodels/link_your_partner_account_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LinkYourPartnerAccountViewModel extends StateNotifier<LinkYourPartnerAccountState> {
  final NavigationService navigationService;
  LinkYourPartnerAccountViewModel(this.navigationService) : super(const LinkYourPartnerAccountState());

  static const String correctPassword = '123456';

  void updatePartnerId(String id) {
    state = state.copyWith(partnerId: id);
  }

  void updatePassword(String password) {
    state = state.copyWith(password: password, isPasswordValid: true);
  }

  void handleListAccount() {
    state = state.copyWith(isLoading: true);
    // Simulate a network call or validation
    Future.delayed(const Duration(seconds: 2), () {
      if (state.password == correctPassword) {
        // Navigate to the next screen or show success message
        navigationService.openBottomSheet(
          PaymentSuccessfullBottomsheet(
            imageAsset: AppImages.iconParkSuccess,
            title: 'Your partner account has been linked successfully!',
            buttonLabel: 'Okay',
            onButtonPressed: () {
              navigationService.goBack();
              navigationService.navigateTo('/partner-dashboard-page');
            },
          ),
          enableTapToClose: false
        );
      } else {
        state = state.copyWith(isLoading: false, isPasswordValid: false);
      }
    });
  }

  void handleForgotPassword() {
    navigationService.openBottomSheet(
    // @Todo: Implement logic to handle forgot password
    KycApplicationCoustomButtomsheet(
        imageAsset: AppImages.checkEmailAuto,
        title: 'Check your mail',
        description: 'Instructions to your change password\nhave been sent to ',
        highlightedText: 'rajiv.k@emudhra.com',
        buttonLabel: 'Okay',
        onButtonPressed: () {
          navigationService.goBack();
        },
      ),
      enableSwipeDownToClose: false
    );
  }

  bool isFormValid() {
    return state.partnerId.isNotEmpty && state.password.isNotEmpty && state.isPasswordValid;
  }
}
