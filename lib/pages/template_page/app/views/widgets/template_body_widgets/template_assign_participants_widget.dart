import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/add_participants_button.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/selected_participant_card.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_preview_widgets/template_preview_header.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TemplateAssignParticipantsWidget extends ConsumerWidget {
  final TemplateEntity template;
  const TemplateAssignParticipantsWidget({
    super.key,
    required this.template,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateState = ref.watch(templatePageProvider);
    final templateViewModel = ref.watch(templatePageProvider.notifier);
    final requiredCount = templateState.signatoryCount;
    final isEnabled = templateViewModel.areAllParticipantsAssigned();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            TemplatePreviewHeader(
              title: AppLocalizations.of(context)?.assign_participants ??
                  "Assign participants",
              isEditIcon: false,
            ),
            const SizedBox(
              height: 16,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (int i = 0; i < requiredCount; i++)
                        _buildParticipantSlot(context, i,
                            templateState.selectedParticipants, ref),
                    ],
                  ),
                ),
              ),
            ),
            Container(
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
                          label:
                              AppLocalizations.of(context)?.assign ?? "Assign",
                          isEnabled: isEnabled,
                          onPressed: () async {
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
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
                '${AppLocalizations.of(context)?.participant ?? "Participant"} ${index + 1} (Signer)'),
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
            isEditable: true,
          )
        else
          AddParticipantButton(index: index),
        const SizedBox(height: 20),
      ],
    );
  }
}
