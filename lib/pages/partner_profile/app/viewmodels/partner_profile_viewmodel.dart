import 'package:em_signer_flutter/pages/partner_profile/app/viewmodels/partner_profile_state.dart';
import 'package:em_signer_flutter/pages/partner_profile/domain/entities/partner_banking_info_entity.dart';
import 'package:em_signer_flutter/pages/partner_profile/domain/entities/partner_business_info_entity.dart';
import 'package:em_signer_flutter/pages/partner_profile/domain/entities/partner_personal_info_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PartnerProfileViewmodel extends StateNotifier<PartnerProfileState> {
  PartnerProfileViewmodel() : super(PartnerProfileState());

  Future<void> fetchPartnerProfileData() async {
    // Initialize the state with default values or fetch data
    state = PartnerProfileState(isLoading: true);
    Future.delayed(const Duration(seconds: 2), () {
      // Simulate fetching data
      state = PartnerProfileState(
        isLoading: false,
        personalInfo: PartnerPersonalInfoEntity(
          name: 'John Doe',
          email: 'john.doe@emudhra.com',
          mobileNumber: '+91 84119 87231',
          dateOfBirth: '14 August, 2022',
          pan: 'PAN1234567890',
          gender: 'Male',
          alternateNumber: '1234567890',
        ),
        businessInfo: PartnerBusinessInfoEntity(
          gstin: '29ABCDE1234F2Z5',
          organisationName: 'Elite Accounting Pvt. Ltd.',
          loginId: '12005678',
          partnerType: 'Individual',
          operatorId: '1234567890',
          bpDate: '14 August, 2022',
        ),
        bankingInfo: PartnerBankingInfoEntity(
          accountNumber: '00040500277',
          ifscCode: 'DLXB0000092',
          beneficiaryName: 'Rajiv S. Kakati',
          bankName: 'HDFC Bank',
          branchName: 'Main Branch',
          gstin: '29ABCDE1234F2Z5',
          chequeLink: 'https://www.emudhra.com/cheque',
          panForTds: 'PAN1234567890',
        ),
      );
    });
  }

  void onPartnerPersonalInfoEdit() {
    // Handle edit action for personal info
    print('Edit personal info tapped');
  }
  void onPartnerBusinessInfoEdit() {
    // Handle edit action for business info
    print('Edit business info tapped');
  }
  void onPartnerBankingInfoEdit() {
    // Handle edit action for banking info
    print('Edit banking info tapped');
  }
}