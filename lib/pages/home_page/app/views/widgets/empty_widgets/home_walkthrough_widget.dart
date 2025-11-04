import 'package:em_signer_flutter/commons/components/button/app/views/text_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class HomeWalkthroughWidget extends StatelessWidget {
  final VoidCallback onSkip;
  final String title;
  final String description;
  final String skipText;

  const HomeWalkthroughWidget(
      {super.key,
      required this.onSkip,
      required this.title,
      required this.description,
      required this.skipText});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 256.0,
      padding: const EdgeInsets.only(top: 12, right: 12, left: 12, bottom: 0),
      decoration: const BoxDecoration(
        color: Color(0xFFFFF6F1),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Aligns text to the left
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          H4Medium(text: title), // Using the H4Medium widget for title
          const SizedBox(height: 8), // Spacing between title and description

          // Description
          B4Medium(
            text: description,
            color: AppColors.brandNeutral500,
          ), // Using the B4Medium widget for description
          const SizedBox(height: 12), // Spacing before the button

          // Skip Button
          TextButtonWidget(
            label: skipText,
            labelColor: AppColors.brandSecondary500,
            onPressed: () {
              print('TextButton onPressed called');
              onSkip();
            },
          ),
        ],
      ),
    );
  }
}
