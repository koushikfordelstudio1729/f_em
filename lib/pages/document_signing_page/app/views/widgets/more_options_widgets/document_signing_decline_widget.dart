import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'widgets/reason_field.dart';

class DocumentSigningDeclineWidget extends ConsumerWidget {
  const DocumentSigningDeclineWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(documentSigningPageProvider);
    final viewModel = ref.read(documentSigningPageProvider.notifier);

    final remark = ref.watch(documentSigningPageProvider).declinedRemark ?? '';

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          ref
              .read(documentSigningPageProvider.notifier)
              .updateDeclinedRemark('');
        }
      },
      child: SizedBox(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  H2Medium(
                      text: AppLocalizations.of(context)
                              ?.are_you_sure_you_want_to_decline ??
                          'Are you sure you want to decline?'),
                  const SizedBox(height: 16),
                  ReasonField(
                    initialValue: remark,
                    hintText: AppLocalizations.of(context)
                            ?.specify_the_reason_for_declining_the_envelope ??
                        'Specify the reason for declining the envelope',
                    isMaximumLimit: false,
                    onChanged: (value) {
                      ref
                          .read(documentSigningPageProvider.notifier)
                          .updateDeclinedRemark(value);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            // Bottom Buttons
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Row(
                children: [
                  // Cancel Button
                  Expanded(
                    child: OutlinedButtonWidget(
                      label: AppLocalizations.of(context)?.cancel ?? 'Cancel',
                      labelColor: AppColors.brandNeutral900,
                      borderColor: AppColors.brandNeutral400,
                      onPressed: () {
                        Navigator.pop(context);
                        ref
                            .read(documentSigningPageProvider.notifier)
                            .updateDeclinedRemark('');
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Decline Button
                  Expanded(
                    child: SolidButtonWidget(
                      isEnabled: !state.isLoading,
                      isLoading: state.isLoading,
                      label: AppLocalizations.of(context)?.decline ?? 'Decline',
                      backgroundColor: AppColors.stateRed700,
                      onPressed: remark.isNotEmpty
                          ? () =>
                              viewModel.declineWorkflow(context, remark, ref)
                          : null,
                      disableBackgroundColor: AppColors.stateRed300,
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
