import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/viewmodels/template_page_state.dart';
import 'package:em_signer_flutter/pages/template_page/app/viewmodels/template_page_viewmodel.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/add_participants_button.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/email_id_preference_buttomsheet/participant_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:collection/collection.dart';

class EditParticipants extends ConsumerWidget {
  const EditParticipants({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateState = ref.watch(templatePageProvider);
    final templateViewModel = ref.watch(templatePageProvider.notifier);
    final requiredCount = templateState.signatoryCount;

    // Check if current participants match original participants
    final hasChanges = !const ListEquality().equals(
        templateState.selectedParticipants,
        templateState.originalParticipantsWhileUpdate);

    // Check if all required slots are filled
    final isValid = templateViewModel.areAllParticipantsAssigned();

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        // Reset to original participants if not saved
        templateViewModel.resetParticipants();
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                H2Medium(
                    text: AppLocalizations.of(context)?.edit_participants ??
                        "Edit participants"),
                const SizedBox(height: 20),
                for (int i = 0; i < requiredCount; i++)
                  _buildParticipantSlot(
                      context, i, templateState, templateViewModel),
                const SizedBox(height: 24),
              ],
            ),
          ),
          Container(
            width: double.maxFinite,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            child: SolidButtonWidget(
              label: 'Update',
              isEnabled: hasChanges && isValid,
              onPressed: hasChanges && isValid
                  ? () {
                      templateViewModel.saveParticipantChanges();
                      Navigator.pop(context);
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParticipantSlot(
      BuildContext context,
      int index,
      TemplatePageState templateState,
      TemplatePageViewModel templateViewModel) {
    final participant = index < templateState.selectedParticipants.length
        ? templateState.selectedParticipants[index]
        : null;
    final hasParticipant = participant?.email != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (index > 0) const SizedBox(height: 20),
        B3Medium(
            text:
                "Participant ${index + 1} (${participant?.role?.toString() ?? 'Participant'})"),
        const SizedBox(height: 8),
        if (hasParticipant)
          ParticipantCard(
            name: participant!.name ?? '',
            email: participant.email ?? '',
            initials: Utils.getInitials(participant.name ?? ''),
            participantIndex: index,
            onRemove: () => templateViewModel.removeParticipant(index),
          )
        else
          AddParticipantButton(index: index),
      ],
    );
  }
}
