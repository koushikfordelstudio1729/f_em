import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EStampingConfirmationSheet extends ConsumerWidget {
  const EStampingConfirmationSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = AppLocalizations.of(context);

    return Container(
      width: double.maxFinite,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 29),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 124.0,
            child: SvgPicture.asset('assets/images/estamping_confirmation.svg'),
          ),
          const SizedBox(height: 25.0),
          H2Medium(
            text: localizations?.form_controls_not_supported ??
                'Form controls not supported!',
          ),
          const SizedBox(height: 4.0),
          B3Medium(
            text: localizations
                    ?.enabling_online_eStamping_option_will_remove_all_the ??
                'Enabling online eStamping option will remove all the ',
            color: AppColors.brandNeutral600,
          ),
          B3Medium(
            text: localizations?.controls_from_the_form ??
                'controls from the form.',
            color: AppColors.brandNeutral600,
          ),
          const SizedBox(height: 25.0),
          B3Medium(
            text: localizations?.are_you_sure_you_want_to_go_ahead ??
                'Are you sure you want to go ahead?',
            color: AppColors.brandNeutral600,
          ),
          const SizedBox(height: 40.0),
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: localizations?.no_cancel ?? 'No, Cancel',
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  borderColor: AppColors.brandNeutral900,
                  labelColor: AppColors.brandNeutral900,
                ),
              ),
              const SizedBox(
                width: 12.0,
              ),
              Expanded(
                child: SolidButtonWidget(
                  label: localizations?.yes_enable ?? "Yes, Enable",
                  onPressed: () {
                    Navigator.of(context).pop();
                    ref
                        .read(documentPreviewPageProvider.notifier)
                        .enableEstamping();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
