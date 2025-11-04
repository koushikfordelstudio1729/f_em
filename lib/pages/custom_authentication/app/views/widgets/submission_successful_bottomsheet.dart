import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SubmissionSuccessfulBottomsheet extends StatelessWidget {
  const SubmissionSuccessfulBottomsheet({
    super.key,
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
              AppImages.iconParkSuccess,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 24),
          H2Medium(
            text: 'Submission successful',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 25),
          const CustomInfoCard(
            items: [
              InfoItem(label: "Product", value: "Class 3 - General 2 years"),
              InfoItem(label: "Application ID", value: "3557016008"),
            ],
            iconAsset: "",
          ),
          const SizedBox(
            height: 36,
          ),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: "Proceed to eSign",
              onPressed: () {
                // @Todo: need to clear the stack and navigate to the eSign page
                Navigator.of(context).pop(); // Close the bottom sheet first
                Navigator.of(context).pop(); // Close the bottom sheet second
                Navigator.of(context).pop(); // Close the bottom sheet third
                Future.delayed(const Duration(milliseconds: 100), () {
                  GoRouter.of(context).pushNamed('AuthenticateForEsignPage');
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
