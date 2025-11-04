import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'refer_dsc_partner_portal_state.dart';

class ReferDscPartnerPortalViewModel
    extends StateNotifier<ReferDscPartnerPortalState> {

  final NavigationService navigationService;
  ReferDscPartnerPortalViewModel(
      this.navigationService,
  ) : super(ReferDscPartnerPortalState());

  Future<void> init() async {
    // Simulate API or DB fetch delay
    await Future.delayed(const Duration(milliseconds: 500));

    state = state.copyWith(
      isLoading: false,
      basePrice: 1500, // Set base price for the certificate
      name: "Rajiv Kakati",
      mobileNumber: "9876543210",
      email: "rajiv.k@emudhra.com",
    );
  }

  void updateName(String value) {
    state = state.copyWith(name: value);
  }

  void updateMobileNumber(String value) {
    state = state.copyWith(mobileNumber: value);
  }

  void updateEmail(String value) {
    state = state.copyWith(email: value);
  }

  bool isFormValid() {
    return state.name.isNotEmpty &&
           MobileValidator.isValid(state.mobileNumber) &&
           EmailValidator.isValid(state.email) &&
           state.certificateFor != null &&
           state.certificateType != null &&
           state.certificateValidity != null &&
           state.downloadTo != null;
  }

  // Navigation methods
  void handleCancel() {
    navigationService.goBack();
  }

  Future<void> handleProceed() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 1)); // Simulate processing delay
    navigationService.navigateTo(
      '/home'
    );
    state = ReferDscPartnerPortalState();
  }

  // Certificate options
  List<String> get getCertificateForOptions =>
      ["General purpose", "Specific purpose", "DGFT"];

  List<String> get getCertificateTypeOptions =>
      ["Signature", "Encryption", "Combo"];

  List<String> get getCertificateValidityOptions =>
      ["1 Year", "2 Years", "3 Years"];

  List<String> get getDownloadToOptions => ["Crypto", "HSM"];

  // Certificate field updaters
  void setCertificateFor(String value) {
    state = state.copyWith(certificateFor: value);
  }

  void setCertificateType(String value) {
    state = state.copyWith(certificateType: value);
  }

  void setCertificateValidity(String value) {
    state = state.copyWith(certificateValidity: value);
  }

  void setDownloadTo(String value) {
    state = state.copyWith(downloadTo: value);
  }

  // Support options
  List<Map<String, dynamic>> get supportOptions => [
        {'label': 'Priority Support - ₹200', 'price': 200},
        {'label': 'Extended Validity Help - ₹300', 'price': 300},
      ];

  void toggleSupportServices() {
    if (state.includeSupportServices) {
      state = state.copyWith(
        includeSupportServices: false,
        selectedSupportOption: null,
        supportPrice: 0,
      );
    } else {
      state = state.copyWith(includeSupportServices: true);
    }
  }

  void selectSupportOption(String value) {
    final selected = supportOptions.firstWhere(
      (opt) => opt['label'] == value,
      orElse: () => {'price': 0},
    );
    state = state.copyWith(
      selectedSupportOption: value,
      supportPrice: selected['price'] as int,
    );
  }
}
