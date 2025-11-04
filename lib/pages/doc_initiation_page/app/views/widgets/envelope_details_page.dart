import 'dart:async';

import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope_details_form/app/views/envelope_details_form.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EnvelopeDetailsPage extends ConsumerStatefulWidget {
  const EnvelopeDetailsPage({super.key});

  @override
  ConsumerState<EnvelopeDetailsPage> createState() =>
      _EnvelopeDetailsPageState();
}

class _EnvelopeDetailsPageState extends ConsumerState<EnvelopeDetailsPage> {
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(docInitiationPageProvider.notifier);
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    print('global envelope state ${globalEnvelopeState.envelope.name}');
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
        child: EnvelopeDetailsForm(
          initialEnvelopeName: globalEnvelopeState.envelope.name ?? '',
          initialReferenceNumber:
              globalEnvelopeState.envelope.referenceNumber ?? '',
          onEnvelopeNameChanged: (name) {
            viewModel.updateEnvelopeName(name);
          },
          onReferenceNumberChanged: (referenceNumber) {
            viewModel.updateReferenceNumber(referenceNumber);
          },
        ),
      ),
    );
  }
}
