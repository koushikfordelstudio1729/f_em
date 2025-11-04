import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class SignFromOptionsBottomSheet extends StatelessWidget {
  final VoidCallback onPKI;
  final VoidCallback onTOTP;
  final VoidCallback onSMS;

  const SignFromOptionsBottomSheet({
    super.key,
    required this.onPKI,
    required this.onTOTP,
    required this.onSMS,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          H1Medium(text: "Sign from below options:"),
          const SizedBox(height: 20),
          _OptionTile(
            title: 'PKI',
            subtitle: 'Private key stored securely on user\'s device or token',
            onTap: () => {
              Navigator.of(context).pop(),
              onPKI(),
            },
          ),
          const Divider(
            thickness: 0.4,
            color: AppColors.brandNeutral600,
          ),
          _OptionTile(
            title: 'T-OTP',
            subtitle:
                'A temporary password used for authentication, usually via mobile app',
            onTap: onTOTP,
          ),
          const Divider(
            thickness: 0.4,
            color: AppColors.brandNeutral600,
          ),
          _OptionTile(
            title: 'SMS',
            subtitle:
                'Authenticate with OTP using your registered mobile number',
            onTap: onSMS,
          ),
        ],
      ),
    );
  }
}

typedef VoidCallback = void Function();

class _OptionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _OptionTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B2Bold(text: title),
            const SizedBox(height: 8),
            B3Medium(
              text: subtitle,
              color: AppColors.brandNeutral600,
            ),
          ],
        ),
      ),
    );
  }
}
