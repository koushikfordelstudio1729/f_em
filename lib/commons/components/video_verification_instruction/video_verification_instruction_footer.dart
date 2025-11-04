import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/video_verification/widget/video_consent_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VideoVerificationFooter extends ConsumerWidget {
  final VoidCallback onVideoSubmit;

  const VideoVerificationFooter({super.key, required this.onVideoSubmit});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Column(
        children: [
          B3Regular(
            text: 'Please be mindful that we\'ll record your face & background',
            color: AppColors.brandNeutral600,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: 'I understand',
              onPressed: () => _handleUnderstandPressed(context, ref),
            ),
          ),
        ],
      ),
    );
  }

  void _handleUnderstandPressed(BuildContext context, WidgetRef ref) {
    openCustomBottomSheet(
      context: context,
      child: VideoConsentBottomSheet(
        onVideoSubmit: onVideoSubmit,
      ),
    );
  }
}
