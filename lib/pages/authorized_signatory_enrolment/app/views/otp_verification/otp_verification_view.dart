import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/otp_verification/widget/credentials_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpVerificationView extends ConsumerWidget {
  const OtpVerificationView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomInfoCard(
            items: [
              InfoItem(
                label: "Name",
                value: "Rajiv S. Kakati",
              ),
              InfoItem(
                label: "Email",
                value: "rajiv.k@emudhra.com",
              ),
              InfoItem(
                label: "Mobile",
                value: "+91 84119 87231",
              ),
            ],
          ),
          SizedBox(height: 24),
          CredentialsFormWidget(),
        ],
      ),
    );
  }
}
