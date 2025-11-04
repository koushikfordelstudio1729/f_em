import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_details_card.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/pages/organization_applicant/domain/entities/organization_applicant_entity.dart';
import 'package:flutter/material.dart';

class SignatoryInfoBottomSheet extends StatelessWidget {
  final OrganizationApplicantEntity organisationEntity;

  const SignatoryInfoBottomSheet({
    super.key,
    required this.organisationEntity,
  });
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
                value: organisationEntity.name,
              ),
              InfoItem(
                label: "Email",
                value: organisationEntity.email,
              ),
              InfoItem(
                label: "Mobile",
                value: organisationEntity.mobile,
              ),
            ],
            iconAsset: "",
          ),
          const SizedBox(height: 10),
          CustomDetailsCard(
            items: [
              InfoItem(
                label: 'Product name',
                value: organisationEntity.productName,
              ),
              InfoItem(
                label: 'Application ID',
                value: organisationEntity.applicationId,
              ),
              InfoItem(
                label: 'Organisation name',
                value: organisationEntity.organisationName,
              ),
              InfoItem(
                label: 'Organisation unit',
                value: organisationEntity.organisationUnit,
              ),
              InfoItem(
                label: 'PAN',
                value: organisationEntity.pan,
              ),
              InfoItem(
                label: 'Date of birth',
                value: organisationEntity.dateOfBirth,
              ),
              InfoItem(
                label: 'Employee ID',
                value: organisationEntity.employeeId,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
