import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/views/setup_credentials/setup_credentials_state.dart';
import 'package:flutter/material.dart';

class SetupCredentialsBottomsheet extends StatelessWidget {
  final SetupCredentialsState state;

  const SetupCredentialsBottomsheet({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(children: [
        CustomInfoCard(
          items: [
            InfoItem(label: 'Product', value: state.productName),
            InfoItem(label: 'Application ID', value: state.applicationId),
          ],
          iconAsset: "",
        ),
        const SizedBox(height: 10),
        CustomInfoCard(
          isSpaceBetween: true,
          items: [
            InfoItem(label: 'Applicant Name', value: state.applicantName),
            InfoItem(label: 'Mobile', value: state.mobile),
            InfoItem(label: 'Email id', value: state.emailId),
            InfoItem(label: 'PAN', value: state.pan),
            InfoItem(label: 'BOD', value: state.dob),
          ],
          iconAsset: "",
        ),
      ]),
    );
  }
}
