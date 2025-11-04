import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_preview_widgets/template_preview_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FormTemplateCtaWidget extends ConsumerWidget {
  final int? linkworklfowId;
  const FormTemplateCtaWidget({super.key, this.linkworklfowId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateViewModel = ref.read(templatePageProvider.notifier);
    final templatePageState = ref.watch(templatePageProvider);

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
              if (templatePageState.formTemplateFlowState.currentStep > 1)
                Expanded(
                  child: OutlinedButtonWidget(
                    label: AppLocalizations.of(context)?.go_back ?? 'Go back',
                    labelColor: AppColors.brandNeutral900,
                    borderColor: AppColors.brandNeutral900,
                    onPressed: () {
                      templateViewModel.goToPreviousStep();
                    },
                  ),
                ),
              if (templatePageState.formTemplateFlowState.currentStep > 1)
                const SizedBox(width: 12),
              Expanded(
                child: SolidButtonWidget(
                  label:
                      templatePageState.formTemplateFlowState.currentStep == 1
                          ? AppLocalizations.of(context)?.proceed_to_upload ??
                              'Proceed to upload'
                          : AppLocalizations.of(context)?.proceed ?? 'Proceed',
                  onPressed: templateViewModel.isCurrentStepValid()
                      ? () async {
                          if (templatePageState
                                  .formTemplateFlowState.currentStep ==
                              1) {
                            if (templatePageState.formTemplateFlowState
                                .referenceNumber.isNotEmpty) {
                              await templateViewModel.checkReferenceNumber(
                                  templatePageState
                                      .formTemplateFlowState.referenceNumber);
                            }

                            templateViewModel.goToNextStep(context);
                          }
                          if (templatePageState
                                  .formTemplateFlowState.currentStep ==
                              2) {
                            await templateViewModel.uploadTemplateDocuments();

                            templateViewModel.goToNextStep(context);
                          }
                          if (templatePageState
                                  .formTemplateFlowState.currentStep ==
                              3) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TemplatePreviewPage(
                                  template: ref
                                      .watch(templatePageProvider)
                                      .formTemplateFlowState
                                      .currentTemplate,
                                  isFlexiForm: false,
                                  linkworklfowId: linkworklfowId,
                                ),
                              ),
                            );
                          }
                        }
                      : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
