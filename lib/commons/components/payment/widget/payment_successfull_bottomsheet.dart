import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class PaymentSuccessfullBottomsheet extends StatelessWidget {
  final String? imageAsset;
  final String title;
  final String? description;
  final String? highlightedText;
  final String buttonLabel;
  final VoidCallback onButtonPressed;
  final Widget? customContent;

  const PaymentSuccessfullBottomsheet({
    super.key,
    this.imageAsset,
    required this.title,
    this.description,
    this.highlightedText,
    required this.buttonLabel,
    required this.onButtonPressed,
    this.customContent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
            SizedBox(
              height: 100,
              child: Image.asset(
                imageAsset ?? AppImages.iconParkSuccess,
                fit: BoxFit.contain,
              ),
            ),
          const SizedBox(height: 24),

          // Title
          H2Medium(
            text: title,
            textAlign: TextAlign.center,
          ),

          // Optional description with highlighted text
          if (description != null || highlightedText != null) ...[
            const SizedBox(height: 12),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                ),
                children: [
                  if (description != null) TextSpan(text: description),
                  if (highlightedText != null)
                    TextSpan(
                      text: highlightedText,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 32),

          // Custom content if provided
          if (customContent != null) ...[
            customContent!,
            const SizedBox(height: 24),
          ],
          // Button
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: buttonLabel,
              onPressed: onButtonPressed,
            ),
          ),
        ],
      ),
    );
  }
}
