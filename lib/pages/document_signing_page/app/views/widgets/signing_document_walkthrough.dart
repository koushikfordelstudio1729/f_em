import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SigningDocumentWalkthrough extends ConsumerWidget {
  final VoidCallback onSkip;

  const SigningDocumentWalkthrough({
    super.key,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: 256.0,
      padding: const EdgeInsets.only(top: 12, right: 12, left: 12, bottom: 12),
      decoration: const BoxDecoration(
        color: Color(0xFFFFF6F1),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Aligns text to the left
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          H4Medium(
              text: AppLocalizations.of(context)?.check_your_inputs ??
                  'Check for your inputs'),
          const SizedBox(height: 8),

          // Description
          B4Medium(
            text: AppLocalizations.of(context)?.view_signature_spots ??
                'View spots that need your signature',
            color: AppColors.brandNeutral500,
          ), // Using the B4Medium widget for description
          const SizedBox(height: 5), // Spacing before the button
          GestureDetector(
            onTap: () {
              print('TextButton onPressed called');
              onSkip();
            },
            child: Container(
              padding:
                  const EdgeInsets.only(top: 4, right: 0, left: 2, bottom: 4),
              child: Text(
                AppLocalizations.of(context)?.done ?? 'Done',
                style: const TextStyle(
                  color: Color(0xFFF36F21),
                  fontSize: 12,
                  height: 1.5,
                  fontFamily: 'Gilroy-SemiBold',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
