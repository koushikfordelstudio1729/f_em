import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/kyc_proress_card/kyc_section_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/kyc_application_entity.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class KycApplicationCard extends StatelessWidget {
  final KycApplicationEntity application;
  final bool passwordSet;
  final VoidCallback? onTap;
  final String iconAsset;
  final double iconSize;

  const KycApplicationCard({
    super.key,
    required this.application,
    required this.passwordSet,
    this.onTap,
    this.iconAsset = AppIcons.infoIcon,
    this.iconSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.accentIndigo200,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          _buildApplicationDetails(),
          const SizedBox(height: 16),
          _buildProgressBar(),
          ...application.sections.map((section) => KycSectionWidget(
                passwordSet: passwordSet,
                section: section,
              )),
        ],
      ),
    );
  }

  Widget _buildApplicationDetails() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _buildDetailRow(
                      'Application ID: ', application.applicationId),
                  const SizedBox(height: 8),
                  _buildDetailRow('Product: ', application.product),
                  const SizedBox(height: 4),
                  _buildDetailRow('Type: ', application.type),
                  const SizedBox(height: 8),
                  _buildDetailRow('Org Name: ', application.orgName),
                  const SizedBox(height: 4),
                  _buildDetailRow('Org Unit: ', application.orgUnit),
                ]),
                if (iconAsset.isNotEmpty)
                  Column(
                    children: [
                      SvgPicture.asset(
                        AppIcons.infoIcon,
                        width: 16,
                        height: 16,
                        colorFilter: const ColorFilter.mode(
                            AppColors.brandNeutral600, BlendMode.srcIn),
                      )
                    ],
                  )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      children: [
        B4Medium(
          text: label,
          color: AppColors.brandNeutral600,
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.brandNeutral900,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBar() {
    return ClipRRect(
      child: LinearProgressIndicator(
        value: application.progressValue,
        backgroundColor: const Color(0xFFD9D9D9),
        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF28C225)),
        minHeight: 4,
      ),
    );
  }
}
