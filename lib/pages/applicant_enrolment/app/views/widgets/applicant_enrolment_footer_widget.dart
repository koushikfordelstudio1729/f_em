import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class ApplicantEnrolmentFooterWidget extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onProceed;
  final bool isProceedEnabled;
  final String? disclaimerText; // Optional disclaimer text

  const ApplicantEnrolmentFooterWidget({
    super.key,
    required this.onCancel,
    required this.onProceed,
    required this.isProceedEnabled,
    this.disclaimerText, // Optional parameter
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (disclaimerText != null && disclaimerText!.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Center(
              child: B3Medium(
                text: disclaimerText!,
                color: AppColors.brandNeutral600,
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: "Cancel",
                  onPressed: onCancel,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SolidButtonWidget(
                  label: "Proceed",
                  onPressed: isProceedEnabled ? onProceed : null,
                  isEnabled: isProceedEnabled,
                  backgroundColor: AppColors.brandPrimary600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const FooterWidget(),
        const SizedBox(height: 16),
      ],
    );
  }
}
