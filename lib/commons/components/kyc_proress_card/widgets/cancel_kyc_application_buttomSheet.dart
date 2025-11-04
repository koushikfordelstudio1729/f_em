import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/svgimage_to_svgicon.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class CancelKycApplicationButtomsheet extends StatelessWidget {
  final VoidCallback onButtonPressed;
  final VoidCallback onKycCancelled;

  const CancelKycApplicationButtomsheet({
    super.key,
    required this.onButtonPressed,
    required this.onKycCancelled,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const SizedBox(height: 10),
        const SizedBox(
          height: 120,
          child: SvgIcon(
            assetPath: AppIcons.cancelDoc,
          ),
        ),
        const SizedBox(height: 24),

        // Title
        H2Medium(
          text: 'Are you sure, you want to cancel the KYC?',
          textAlign: TextAlign.center,
        ),

        B3Medium(
          text: 'DSC cannot be issued unless KYC is completed.',
          textAlign: TextAlign.center,
          color: AppColors.brandNeutral600,
        ),

        const SizedBox(height: 32),

        // Two Buttons
        Row(
          children: [
            Expanded(
              child: OutlinedButtonWidget(
                label: 'Back',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SolidButtonWidget(
                label: 'Cancel KYC',
                onPressed: onKycCancelled,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),
        const FooterWidget(),
      ]),
    );
  }
}
