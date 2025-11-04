import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class ReferCard extends StatelessWidget {
  /// Title at the top of the card
  final String title;

  /// Body text under the title
  final String description;

  /// Callback when the user taps the button
  final VoidCallback onRefer;

  const ReferCard({
    super.key,
    required this.title,
    required this.description,
    required this.onRefer,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.brandNeutral100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text and button
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  H2Bold(text: title, color: AppColors.brandNeutral900),
                  const SizedBox(height: 8),
                  B4Medium(text: description, color: AppColors.brandNeutral600),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButtonWidget(
                      label: 'Refer',
                      onPressed: onRefer,
                      labelColor: AppColors.brandPrimary600,
                      borderColor: AppColors.brandPrimary600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
