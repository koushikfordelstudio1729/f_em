import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/add_signature_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'selected_signatures_list.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class UploadSignatureWidget extends ConsumerWidget {
  const UploadSignatureWidget({super.key});

  String _getTitle(bool isInitials) {
    return isInitials ? "Initials image" : "Signature image";
  }

  String _getUploadButtonText(bool isInitials) {
    return isInitials ? 'Upload initials' : 'Click to upload';
  }

  String _getUploadDescription(bool isInitials) {
    return isInitials
        ? 'Upload an image of your initials. File size should not exceed 200KB. Allowed file types are JPG, JPEG & PNG'
        : 'File size should not exceed 200KB. Allowed file types are JPG, JPEG & PNG';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signatureState = ref.watch(signatureProvider);
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final isInitials = signatureState.isInitials;

    // Ensure the uploaded files list is not empty
    final hasUploadedFiles = signatureState.uploadedFiles.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Medium(text: _getTitle(isInitials)),
            const SizedBox(height: 16),
            if (!hasUploadedFiles)
              GestureDetector(
                onTap: signatureViewModel.pickAndProcessSignature,
                child: _buildEmptyUploadArea(isInitials),
              )
            else
              SelectedSignaturesList(
                signatures: signatureState.uploadedFiles
                    .map(
                      (file) => SignatureEntity(
                        id: file.id,
                        name: file.name,
                        type: eSignatureType.uploaded,
                        status: 'ready',
                        uploadProgress: file.progress,
                      ),
                    )
                    .toList(),
                progressMap: {
                  for (var file in signatureState.uploadedFiles)
                    file.id: file.progress,
                },
                onRemoveSignature: (signature) {
                  signatureViewModel.removeUploadedFile();
                },
                isInitials: isInitials,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyUploadArea(bool isInitials) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        shape: AppBorders.dashedBorder(
          dashWidth: 6.0,
          dashSpace: 6.0,
          strokeWidth: 1.0,
          color: AppColors.brandNeutral400,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.accentPurple100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SvgPicture.asset(
              AppIcons.fileUploadIcon,
              width: 32,
              height: 32,
              colorFilter: const ColorFilter.mode(
                AppColors.brandPrimary600,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(height: 12),
          H4Medium(
            text: _getUploadButtonText(isInitials),
            color: AppColors.brandPrimary600,
          ),
          const SizedBox(height: 4),
          B4Regular(
            text: _getUploadDescription(isInitials),
            color: AppColors.brandNeutral500,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  //   return Padding(
  //     padding: const EdgeInsets.all(12.0),
  //     child: Column(
  //       mainAxisSize: MainAxisSize.min,
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         B3Medium(text: _getTitle(isInitials)),
  //         const SizedBox(height: 16),
  //         if (!hasUploadedFiles)
  //           GestureDetector(
  //             onTap: signatureViewModel.pickAndProcessSignature,
  //             child: _buildEmptyUploadArea(isInitials),
  //           )
  //         else
  //           SelectedSignaturesList(
  //             signatures: signatureState.uploadedFiles
  //                 .map(
  //                   (file) => SignatureEntity(
  //                     id: file.id,
  //                     name: file.name,
  //                     type: eSignatureType.uploaded,
  //                     status: 'ready',
  //                     uploadProgress: file.progress,
  //                   ),
  //                 )
  //                 .toList(),
  //             progressMap: {
  //               for (var file in signatureState.uploadedFiles)
  //                 file.id: file.progress,
  //             },
  //             onRemoveSignature: (signature) {
  //               signatureViewModel.removeUploadedFile();
  //             },
  //             isInitials: isInitials,
  //           ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildEmptyUploadArea(bool isInitials) {
  //   return Container(
  //     padding: const EdgeInsets.all(12),
  //     decoration: ShapeDecoration(
  //       shape: AppBorders.dashedBorder(
  //         dashWidth: 6.0,
  //         dashSpace: 6.0,
  //         strokeWidth: 1.0,
  //         color: AppColors.brandNeutral400,
  //         borderRadius: BorderRadius.circular(8),
  //       ),
  //     ),
  //     child: Column(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       children: [
  //         Container(
  //           width: 48,
  //           height: 48,
  //           padding: const EdgeInsets.all(8),
  //           decoration: BoxDecoration(
  //             color: AppColors.accentPurple100,
  //             borderRadius: BorderRadius.circular(8),
  //           ),
  //           child: SvgPicture.asset(
  //             AppIcons.fileUploadIcon,
  //             width: 32,
  //             height: 32,
  //             colorFilter: const ColorFilter.mode(
  //               AppColors.brandPrimary600,
  //               BlendMode.srcIn,
  //             ),
  //           ),
  //         ),
  //         const SizedBox(height: 12),
  //         H4Medium(
  //           text: _getUploadButtonText(isInitials),
  //           color: AppColors.brandPrimary600,
  //         ),
  //         const SizedBox(height: 4),
  //         B4Regular(
  //           text: _getUploadDescription(isInitials),
  //           color: AppColors.brandNeutral500,
  //           textAlign: TextAlign.center,
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
