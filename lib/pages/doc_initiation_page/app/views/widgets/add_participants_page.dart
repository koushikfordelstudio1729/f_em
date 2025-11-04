import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/empty_add_participants_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/participants_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddParticipantsPage extends ConsumerWidget {
  const AddParticipantsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final participants = globalEnvelopeState.envelope.participants ?? [];
    final groups = globalEnvelopeState.envelope.groups ?? [];

    return participants.isNotEmpty || groups.isNotEmpty
        ? const ParticipantsDataWidget()
        : const EmptyAddParticipantsWidget();
  }
}
