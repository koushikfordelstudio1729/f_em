
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/domain/entities/applicant_entity.dart';

class DscForeignApplicantStep1State {
  final bool isLoading;
  final ApplicantEntity applicant;

  const DscForeignApplicantStep1State({
    required this.isLoading,
    required this.applicant,
  });

  factory DscForeignApplicantStep1State.initial() {
    return DscForeignApplicantStep1State(
      isLoading: true,
      applicant: ApplicantEntity.empty(),
    );
  }

  DscForeignApplicantStep1State copyWith({
    bool? isLoading,
    ApplicantEntity? applicant,
  }) {
    return DscForeignApplicantStep1State(
      isLoading: isLoading ?? this.isLoading,
      applicant: applicant ?? this.applicant,
    );
  }
}
