import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/video_verification/video_recording_flow.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class VideoConsentBottomSheet extends StatefulWidget {
  const VideoConsentBottomSheet({
    super.key,
    required this.onVideoSubmit,
  });

  final VoidCallback onVideoSubmit;

  @override
  State<VideoConsentBottomSheet> createState() =>
      _VideoConsentBottomSheetState();
}

class _VideoConsentBottomSheetState extends State<VideoConsentBottomSheet> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 30,
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                isChecked = !isChecked;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              width: double.maxFinite,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    isChecked
                        ? AppIcons.checkboxCheckedIcon
                        : AppIcons.checkboxUncheckedIcon,
                    height: 24,
                    width: 24,
                    colorFilter: ColorFilter.mode(
                      isChecked
                          ? AppColors.brandPrimary700
                          : AppColors.brandNeutral700,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: B3Regular(
                      text:
                          'I give my consent for video verification to eMudhra Limited to comply with the KYC regulations',
                    ),
                  )
                ],
              ),
            ),
          ),

          const SizedBox(height: 42),

          // Proceed button
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: 'Proceed',
              labelColor: Colors.white,
              isEnabled: isChecked,
              backgroundColor: AppColors.brandPrimary600,
              disableBackgroundColor: AppColors.brandPrimary300,
              onPressed: isChecked
                  ? () {
                      Navigator.of(context).pop();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => VideoRecordingFlow(
                            onVideoSubmit: widget.onVideoSubmit,
                          ),
                        ),
                      );
                    }
                  : () {},
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
