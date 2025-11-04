import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MoreOptionsInfoWidget extends StatelessWidget {
  final String infoText;
  final VoidCallback onOkayPressed;

  const MoreOptionsInfoWidget({
    Key? key,
    required this.infoText,
    required this.onOkayPressed,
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
            AppImages.moreOptionInfo,
            height: 125,
          ),
          const SizedBox(height: 24),

          // Info Text
          B2Medium(
            text: infoText,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),

          // Okay Button
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: AppLocalizations.of(context)?.okay ?? 'Okay',
              onPressed: onOkayPressed,
            ),
          ),
        ],
      ),
    );
  }
}
