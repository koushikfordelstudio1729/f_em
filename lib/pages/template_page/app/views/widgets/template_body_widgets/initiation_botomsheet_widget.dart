import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/envelope_details_form/app/views/envelope_details_form.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InitiationBottomSheetWidget extends ConsumerWidget {
  final TemplateEntity template;

  const InitiationBottomSheetWidget({super.key, required this.template});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(templatePageProvider.notifier);
    final state = ref.watch(templatePageProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              H3Medium(
                text: template.name,
              ),
              const SizedBox(height: 20.0),
              EnvelopeDetailsForm(
                initialEnvelopeName:
                    state.templateInitiationFormState.envelopeName,
                initialReferenceNumber:
                    state.templateInitiationFormState.referenceNumber ?? '',
                onEnvelopeNameChanged: (name) {
                  viewModel.updateEnvelopeName(name);
                },
                onReferenceNumberChanged: (referenceNumber) {
                  viewModel.updateReferenceNumber(referenceNumber);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
          child: Row(
            children: [
              Expanded(
                child: SolidButtonWidget(
                    label: AppLocalizations.of(context)?.proceed ?? 'Proceed',
                    isLoading: ref.watch(templatePageProvider).isLoading,
                    isEnabled: !(ref.watch(templatePageProvider).isLoading),
                    onPressed: state.templateInitiationFormState.envelopeName
                                .isNotEmpty &&
                            !state.referenceNumberExists
                        ? () async {
                            if (state.templateInitiationFormState
                                        .referenceNumber !=
                                    null &&
                                state.templateInitiationFormState
                                    .referenceNumber!.isNotEmpty) {
                              await viewModel.checkReferenceNumber(state
                                  .templateInitiationFormState
                                  .referenceNumber!);
                            }

                            await viewModel.handleFlexiFormTemplateProceedClick(
                                context, ref, template);
                          }
                        : null),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
