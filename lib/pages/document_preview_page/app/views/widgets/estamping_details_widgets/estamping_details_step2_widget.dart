import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_accordion.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_envelope_details_participant_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EstampingDetailsStep2Widget extends ConsumerWidget {
  const EstampingDetailsStep2Widget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);

    final participants = globalEnvelopeState.envelope.participants ?? [];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...participants.asMap().entries.map((entry) {
              final index = entry.key;
              final participant = entry.value;
              return Column(
                children: [
                  EstampingAccordion(
                    title: "${AppLocalizations.of(context)?.participant ?? "Participant"} ${index + 1}",
                    child: EstampingEnvelopeDetailsParticipantWidget(
                      participant: participant,
                    ),
                  ),
                  const SizedBox(height: 20.0),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
