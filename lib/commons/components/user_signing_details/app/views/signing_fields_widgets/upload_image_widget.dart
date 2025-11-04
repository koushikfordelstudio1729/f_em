import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/document_uploader/app/views/animated_progress_bar.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/providers/user_signing_details_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class UploadImageWidget extends ConsumerWidget {
  final String label;
  final Function(String) onUploadClick;

  const UploadImageWidget({
    super.key,
    required this.label,
    required this.onUploadClick,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userSigningDetails = ref.watch(userSigningDetailsProvider);
    final userSigningDetailsViewModel =
        ref.read(userSigningDetailsProvider.notifier);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          H3Medium(text: label),
          const SizedBox(height: 16),
          if (userSigningDetails.uploadedPhoto != '')
            _buildImageCard(context, 'uploaded', ref)
          else
            _buildImageUploadArea(context, ref),
          const SizedBox(height: 40),
          Row(
            children: [
              Expanded(
                child: SolidButtonWidget(
                  label: 'Upload',
                  onPressed: ref
                          .watch(userSigningDetailsProvider)
                          .uploadedPhoto
                          .isNotEmpty
                      ? () {
                          onUploadClick(ref
                              .watch(userSigningDetailsProvider)
                              .uploadedPhoto);
                          ref
                              .read(userSigningDetailsProvider.notifier)
                              .clearImage();
                        }
                      : null,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildImageUploadArea(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        ref
            .read(userSigningDetailsProvider.notifier)
            .pickImageAndStoreAsBase64(ref, context);
      },
      child: Container(
        width: double.maxFinite,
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
                color: AppColors.brandPrimary50,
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
              text: 'Click to upload',
              color: AppColors.brandPrimary600,
            ),
            const SizedBox(height: 4),
            B4Regular(
              text: 'Max 200KB | JPG, JPEG, PNG',
              color: AppColors.brandNeutral500,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCard(
    BuildContext context,
    String status,
    WidgetRef ref,
  ) {
    final isUploading = status == 'uploading';
    final userSigningDetails = ref.watch(userSigningDetailsProvider);

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 14, 12),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.brandNeutral100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(
            width: 20,
            height: 20,
            AppIcons.attachmentDocumentIcon,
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
                B3Bold(text: userSigningDetails.imageName),
                if (isUploading) ...[
                  const SizedBox(height: 12),
                  const AnimatedProgressBar(
                    progress: 0.5,
                  ),
                ],
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              ref.read(userSigningDetailsProvider.notifier).clearImage();
            },
            child: SvgPicture.asset(
              width: 20,
              height: 20,
              isUploading ? AppIcons.closeIcon : AppIcons.deleteIcon,
              colorFilter: ColorFilter.mode(
                isUploading ? AppColors.brandNeutral700 : AppColors.stateRed600,
                BlendMode.srcIn,
              ),
            ),
          )
        ],
      ),
    );
  }
}
