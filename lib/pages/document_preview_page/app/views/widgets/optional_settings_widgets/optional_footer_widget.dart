import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OptionalFooterWidget extends ConsumerWidget {
  const OptionalFooterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docPreviewState = ref.watch(documentPreviewPageProvider);
    final currentUser = ref.watch(authProvider.notifier).currentUser!;
    final envelopeState = ref.watch(globalEnvelopeProvider);
    final docPreviewVM = ref.read(documentPreviewPageProvider.notifier);
    final envelope = envelopeState.envelope;
    var isSigning = false;
    var isReviewing = false;
    var isCurrentUserInList = false;
    var onlyCurrent = false;

    if (envelope.participants != null && envelope.participants!.isNotEmpty) {
      isSigning = docPreviewVM.isSignatureNeeded(envelope.participants!,
              currentUser.email!, envelope.workflowtype) &&
          envelope.participants!.any((p) =>
              p.email == currentUser.email && p.role == ParticipantRole.signer);

      isReviewing = docPreviewVM.isSignatureNeeded(envelope.participants!,
              currentUser.email!, envelope.workflowtype) &&
          envelope.participants!.any((p) =>
              p.email == currentUser.email &&
              p.role == ParticipantRole.reviewer);

      isCurrentUserInList = envelope.participants!.any((participant) {
        return (participant.email == currentUser.email);
      });

      onlyCurrent = envelope.participants!.length == 1 && isCurrentUserInList;
    }

    String getButtonText() {
      if (isCurrentUserInList) {
        if (onlyCurrent) {
          if (isSigning) {
            return 'Sign the envelope';
          } else if (isReviewing) {
            return 'Review the envelope';
          } else {
            return AppLocalizations.of(context)?.initiate_the_envelope ??
                'Initiate the envelope';
          }
        } else {
          if (isSigning) {
            return 'Sign & Initiate the envelope';
          } else if (isReviewing) {
            return 'Review & Initiate the envelope';
          } else {
            return AppLocalizations.of(context)?.initiate_the_envelope ??
                'Initiate the envelope';
          }
        }
      } else {
        return AppLocalizations.of(context)?.initiate_the_envelope ??
            'Initiate the envelope';
      }
    }

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(27, 75, 185, 0.2),
            blurRadius: 13,
            spreadRadius: 0,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: SolidButtonWidget(
                  label: getButtonText(),
                  onPressed: () {
                    ref
                        .read(documentPreviewPageProvider.notifier)
                        .handleInitialeEnvelopeClick(context, ref);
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
