import 'dart:async';

import 'package:em_signer_flutter/commons/components/envelope_details_form/app/views/envelope_details_form.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/form_template_widgets/template_initiation_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FormTemplateDetailsPage extends ConsumerStatefulWidget {
  const FormTemplateDetailsPage({super.key});

  @override
  ConsumerState<FormTemplateDetailsPage> createState() =>
      _FormTemplateDetailsPageState();
}

class _FormTemplateDetailsPageState
    extends ConsumerState<FormTemplateDetailsPage> {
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
    final templateState = ref.watch(templatePageProvider);
    final templateViewModel = ref.watch(templatePageProvider.notifier);

    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Column(
            children: [
              const TemplateInitiationCard(),
              const SizedBox(height: 24),
              EnvelopeDetailsForm(
                initialEnvelopeName:
                    templateState.formTemplateFlowState.envelopeName,
                initialReferenceNumber:
                    templateState.formTemplateFlowState.referenceNumber,
                onEnvelopeNameChanged: (name) {
                  templateViewModel.updateformTemplateFlowEnvelopeName(name);
                },
                onReferenceNumberChanged: (referenceNumber) {
                  templateViewModel
                      .updateformTemplateFlowReferenceNumber(referenceNumber);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
