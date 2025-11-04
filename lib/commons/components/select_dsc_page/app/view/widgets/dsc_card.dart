import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart'; // Import the custom button
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart'; // Import the images
import 'package:flutter/material.dart';

class DscCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onPressed;

  const DscCard({
    required this.title,
    required this.description,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.brandNeutral100,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Add the homeBanner image here with border radius on top corners
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(10)),
              child: Image.asset(
                AppImages.dscBanner,
                height: 110,
                width: MediaQuery.of(context).size.width - 32,
                fit: BoxFit.fill,
              ),
            ),

            // Content for title, description, and the button
            Container(
              width: MediaQuery.of(context).size.width - 32,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  H2Bold(
                    text: title,
                    color: AppColors.brandNeutral900,
                  ),
                  const SizedBox(height: 8),
                  B3Medium(
                    text: description,
                    color: AppColors.brandNeutral600,
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButtonWidget(
                        label: 'Select',
                        onPressed: onPressed,
                        labelColor: AppColors.brandPrimary600,
                        borderColor: AppColors.brandPrimary600,
                      ),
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
