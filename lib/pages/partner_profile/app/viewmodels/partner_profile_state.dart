import 'package:em_signer_flutter/pages/partner_profile/domain/entities/partner_banking_info_entity.dart';
import 'package:em_signer_flutter/pages/partner_profile/domain/entities/partner_business_info_entity.dart';
import 'package:em_signer_flutter/pages/partner_profile/domain/entities/partner_personal_info_entity.dart';

class PartnerProfileState {
  final bool isLoading;
  final PartnerPersonalInfoEntity? personalInfo;
  final PartnerBusinessInfoEntity? businessInfo;
  final PartnerBankingInfoEntity? bankingInfo;

  PartnerProfileState({
    this.isLoading = false,
    this.personalInfo,
    this.businessInfo,
    this.bankingInfo,
  });

  PartnerProfileState copyWith({
    bool? isLoading,
    PartnerPersonalInfoEntity? personalInfo,
    PartnerBusinessInfoEntity? businessInfo,
    PartnerBankingInfoEntity? bankingInfo,
  }) {
    return PartnerProfileState(
      isLoading: isLoading ?? this.isLoading,
      personalInfo: personalInfo ?? this.personalInfo,
      businessInfo: businessInfo ?? this.businessInfo,
      bankingInfo: bankingInfo ?? this.bankingInfo,
    );
  }
}