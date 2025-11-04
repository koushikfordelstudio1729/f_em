import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/components/kyc_application_card/kyc_application_card.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/domain/entities/kyc_application_entity.dart';
import 'package:flutter/material.dart';

class KycApplicationCardBottomsheet extends StatelessWidget {
  final KycApplicationEntity application;
  final bool passwordSet;
  final VoidCallback? onApplicationTap;
  final VoidCallback? onCancelKyc;

  const KycApplicationCardBottomsheet({
    super.key,
    required this.application,
    required this.passwordSet,
    this.onApplicationTap,
    this.onCancelKyc,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                B1Medium(
                    text: 'Application status',
                    color: AppColors.brandNeutral900),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.brandSecondary200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: B4Medium(
                    text: 'Pending from subscriber',
                    color: AppColors.brandSecondary800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            KycApplicationCard(
              application: KycApplicationEntity(
                applicationId: application.applicationId,
                product: application.product,
                type: application.type,
                orgName: application.orgName,
                orgUnit: application.orgUnit,
                progressValue: application.progressValue,
                isPasswordSet: application.isPasswordSet,
                sections: [],
              ),
              passwordSet: true,
              onTap: () {},
              iconAsset: '',
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                B4Medium(
                  text: 'Status:',
                  color: AppColors.brandNeutral600,
                ),
                B4Medium(
                  text: '80%',
                  color: AppColors.brandNeutral600,
                )
              ],
            ),
            const SizedBox(height: 20),
            const Divider(
              height: 1,
              color: AppColors.brandNeutral400,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                B1Medium(
                  text: 'KYC status',
                  color: AppColors.brandNeutral900,
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.brandSecondary200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: B4Medium(
                    text: 'Pending for CA approval',
                    color: AppColors.brandSecondary800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const CustomInfoCard(
              items: [
                InfoItem(label: "Type", value: "Foreign Individual"),
                InfoItem(label: "Date", value: "29 Jan, 2025 (03:41 PM)"),
              ],
              iconAsset: '',
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: B3Medium(
                text: 'Cancel KYC',
                color: AppColors.brandPrimary600,
              ),
            ),
            const SizedBox(height: 20),
            const Divider(
              height: 1,
              color: AppColors.brandNeutral400,
            ),
            const SizedBox(height: 20),
            B1Medium(
              text: 'Applicant information',
              color: AppColors.brandNeutral900,
            ),
            const SizedBox(height: 10),
            const CustomInfoCard(
              items: [
                InfoItem(label: "Name", value: "Rajiv S. Kakati"),
                InfoItem(label: "Mobile", value: "+1 312 555 0184"),
                InfoItem(label: "Email id", value: "rajiv.k@emudhra.com"),
              ],
              iconAsset: '',
            ),
          ],
        ),
      ),
    );
  }
}
