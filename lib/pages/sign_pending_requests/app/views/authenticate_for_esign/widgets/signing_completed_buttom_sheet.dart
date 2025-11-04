import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class SigningCompletedButtomSheet extends StatelessWidget {
  final VoidCallback onButtonPressed;
  final String txnId;

  const SigningCompletedButtomSheet({
    super.key,
    required this.onButtonPressed,
    required this.txnId,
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

          // Title
          H2Medium(
            text: 'Signing completed successfully',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          B3Medium(
            text: 'Signing has been completed for the \n txnID: $txnId',
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 32),

          // Button
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: 'View signed document',
              onPressed: onButtonPressed,
            ),
          ),
        ],
      ),
    );
  }
}
