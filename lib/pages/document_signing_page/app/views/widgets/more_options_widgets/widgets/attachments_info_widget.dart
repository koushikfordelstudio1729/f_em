import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';

class DocumentSigningAttachmentsInfoWidget extends StatelessWidget {
  final String title;
  final String? infoText;
  final String imageAssetPath;
  final VoidCallback onOkayPressed;
  final String label;

  // New optional parameters for double button layout
  final bool? isDouble;
  final String? secondaryLabel;
  final VoidCallback? onSecondaryPressed;
  final Color? secondaryBackgroundColor;
  final Color? secondaryLabelColor;
  final Color? secondaryBorderColor;
  final bool isSecondaryOutlined;

  const DocumentSigningAttachmentsInfoWidget({
    Key? key,
    required this.title,
    this.infoText,
    required this.imageAssetPath,
    required this.onOkayPressed,
    required this.label,
    this.isDouble = false,
    this.secondaryLabel,
    this.onSecondaryPressed,
    this.secondaryBackgroundColor,
    this.secondaryLabelColor,
    this.secondaryBorderColor,
    this.isSecondaryOutlined = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),

          // Illustration
          Image.asset(
            imageAssetPath,
            height: 125,
          ),
          const SizedBox(height: 25),

          // Title
          H2Medium(
            text: title,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),

          // Conditional Info Text or Spacing
          if (infoText != null && infoText!.isNotEmpty) ...[
            B2Medium(
              text: infoText!,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
          ] else ...[
            const SizedBox(height: 40),
          ],

          // Button Layout
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: isDouble == true
                ? Row(
                    children: [
                      // Secondary Button
                      Expanded(
                        child: isSecondaryOutlined
                            ? OutlinedButtonWidget(
                                label: secondaryLabel ?? '',
                                labelColor: secondaryLabelColor ??
                                    AppColors.brandNeutral900,
                                borderColor: secondaryBorderColor ??
                                    AppColors.brandNeutral400,
                                onPressed: onSecondaryPressed,
                              )
                            : SolidButtonWidget(
                                label: secondaryLabel ?? '',
                                backgroundColor: secondaryBackgroundColor,
                                onPressed: onSecondaryPressed,
                              ),
                      ),
                      const SizedBox(width: 12),
                      // Primary Button
                      Expanded(
                        child: SolidButtonWidget(
                          label: label,
                          onPressed: onOkayPressed,
                        ),
                      ),
                    ],
                  )
                : SizedBox(
                    width: double.infinity,
                    child: SolidButtonWidget(
                      label: label,
                      onPressed: onOkayPressed,
                    ),
                  ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
