import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DocumentLogCard extends StatelessWidget {
  final String initials;
  final String name;
  final String email;
  final String timestamp;
  final String signatureType;
  final String ipAddress;
  final String browserDetails;

  const DocumentLogCard({
    Key? key,
    required this.initials,
    required this.name,
    required this.email,
    required this.timestamp,
    required this.signatureType,
    required this.ipAddress,
    required this.browserDetails,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.accentIndigo100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white,
                  ),
                  child: Center(
                    child: Text(
                      initials,
                      style: const TextStyle(
                        color: AppColors.accentIndigo700,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      B3Bold(
                        text: name,
                        color: AppColors.brandNeutral900,
                      ),
                      B3Regular(
                        text: email,
                        color: AppColors.brandNeutral700,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Info rows
          Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppIcons.accessTimeIcon,
                  width: 16,
                  height: 16,
                ),
                const SizedBox(width: 10),
                B4Medium(
                  text: timestamp,
                  color: AppColors.brandNeutral600,
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppIcons.document3Icon,
                  width: 16,
                  height: 16,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: B4Medium(
                    text: signatureType,
                    color: AppColors.brandNeutral600,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppIcons.placeholderIcon,
                  width: 16,
                  height: 16,
                ),
                const SizedBox(width: 10),
                B4Medium(
                  text: ipAddress,
                  color: AppColors.brandNeutral600,
                ),
              ],
            ),
          ),

          Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppIcons.browserDetailsIcon,
                  width: 16,
                  height: 16,
                ),
                const SizedBox(width: 10),
                B4Medium(
                  text: browserDetails,
                  color: AppColors.brandNeutral600,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
