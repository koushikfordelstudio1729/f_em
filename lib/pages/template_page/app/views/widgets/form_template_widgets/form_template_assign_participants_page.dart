import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/add_participants_button.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/selected_participant_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FormTemplateAssignParticipantsPage extends ConsumerWidget {
  const FormTemplateAssignParticipantsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateState = ref.watch(templatePageProvider);
    final totalSignatoryCount = templateState.signatoryCount;

    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, top: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = 0; i < totalSignatoryCount; i++)
                _buildParticipantSlot(
                    context, i, templateState.selectedParticipants, ref),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildParticipantSlot(BuildContext context, int index,
      List<ParticipantEntity> selectedParticipants, WidgetRef ref) {
    final participant = index < selectedParticipants.length
        ? selectedParticipants[index]
        : null;
    final isSelected = participant?.email != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(
            text:
                '${AppLocalizations.of(context)?.participant ?? "Participant"} ${index + 1} ${AppLocalizations.of(context)?.signer ?? "(Signer)"}'),
        const SizedBox(height: 8),
        if (isSelected)
          SelectedParticipantCard(
            onRemove: () => ref
                .read(templatePageProvider.notifier)
                .removeParticipant(index),
            name: participant!.name ?? '',
            email: participant.email ?? '',
            initials: Utils.getInitials(participant.name ?? ''),
            participantIndex: index,
          )
        else
          AddParticipantButton(index: index),
        const SizedBox(height: 20),
      ],
    );
  }
}
