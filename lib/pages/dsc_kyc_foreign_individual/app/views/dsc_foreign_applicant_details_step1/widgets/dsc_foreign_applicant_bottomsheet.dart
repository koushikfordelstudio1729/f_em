import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_details_card.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/domain/entities/applicant_entity.dart';
import 'package:flutter/material.dart';

class DscForeignApplicantBottomsheet extends StatelessWidget {
  final ApplicantEntity applicant;
  final VoidCallback onConfirm;
  
  const DscForeignApplicantBottomsheet({super.key, required this.applicant, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
           CustomInfoCard(
            items: [
              InfoItem(
                label: "Name",
                value: applicant.name,
              ),
              InfoItem(
                label: "Email",
                value: applicant.email,
              ),
            ],
          ),
          const SizedBox(height: 10),
           CustomDetailsCard(
            items: [
              InfoItem(
                label: "Gender",
                value: applicant.gender,
              ),
              InfoItem(
                label: "PAN",
                value: applicant.pan,
              ),
              InfoItem(
                label: "Date of birth",
                value: applicant.dob,
              ),
              InfoItem(
                label: "Address",
                value: applicant.address,
              ),
              InfoItem(
                label: "State/province",
                value: applicant.state,
              ),
              InfoItem(
                label: "Country",
                value: applicant.country,
              ),
              InfoItem(
                label: "Pin code/ zip code",
                value: applicant.pin,
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: 'Confirm',
              onPressed: onConfirm,
            ),
          ),
        ],
      ),
    );
  }
}
