import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class EnableTOtpBottomsheetSuccess extends StatelessWidget {
  final String? imageAsset;
  final String title;
  final String? description;
  final String? highlightedText;
  final String buttonLabel;
  final VoidCallback onButtonPressed;
  final Widget? customContent;

  const EnableTOtpBottomsheetSuccess({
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
          const SizedBox(height: 24),
          // Button
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: buttonLabel,
              onPressed: onButtonPressed,
            ),
          ),
          const SizedBox(height: 8),
          const FooterWidget(),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
