import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/add_signature_entity.dart';

class SelectedSignatureListItem extends StatelessWidget {
  final SignatureEntity signature;
  final double progress;
  final Function(SignatureEntity) onRemoveSignature;
  final bool isInitials;
  final String fileType;

  const SelectedSignatureListItem({
    super.key,
    required this.signature,
    required this.progress,
    required this.onRemoveSignature,
    required this.isInitials,
    required this.fileType,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.brandNeutral100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(
            AppIcons.templateFolder,
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(
              AppColors.brandPrimary600,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  signature.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                if (signature.status == 'uploading') ...[
                  const SizedBox(height: 8),
                  LinearProgressIndicator(value: progress),
                ],
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              onRemoveSignature(signature);
            },
            child: SvgPicture.asset(
              AppIcons.deleteIcon,
              width: 18,
              height: 18,
              colorFilter: const ColorFilter.mode(
                AppColors.stateRed600,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
