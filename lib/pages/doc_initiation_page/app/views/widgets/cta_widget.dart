import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/create_group_button.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/draft_envelope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CtaWidget extends ConsumerWidget {
  const CtaWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(docInitiationPageProvider.notifier);
    final docInitState = ref.watch(docInitiationPageProvider);
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final globalEnvelopeViewModel = ref.read(globalEnvelopeProvider.notifier);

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
          // if (docInitState.currentStep == docInitState.totalSteps &&
          //     viewModel.isCurrentStepValid())
          // const Padding(
          //   padding: EdgeInsets.only(bottom: 8.0),
          //   child: CreateGroupButton(),
          // ),
          // if (docInitState.currentStep == docInitState.totalSteps &&
          //     viewModel.isCurrentStepValid())
          //   const SizedBox(height: 8),
          Row(
            children: [
              if (docInitState.currentStep > 1)
                Expanded(
                  child: OutlinedButtonWidget(
                    label: AppLocalizations.of(context)?.go_back ?? 'Go back',
                    labelColor: AppColors.brandNeutral900,
                    borderColor: AppColors.brandNeutral900,
                    onPressed: () {
                      if (docInitState.currentStep == docInitState.totalSteps &&
                          globalEnvelopeState.envelope.documents != null &&
                          globalEnvelopeState.envelope.documents!.isNotEmpty) {
                        print('Opening draft envelope from header navigation');
                        openCustomBottomSheet(
                            context: context, child: const DraftEnvelope());
                        return;
                      }
                      viewModel.goToPreviousStep();
                    },
                  ),
                ),
              if (docInitState.currentStep > 1) const SizedBox(width: 12),
              Expanded(
                child: SolidButtonWidget(
                  isLoading: docInitState.isLoading,
                  label: AppLocalizations.of(context)?.proceed ?? 'Proceed',
                  onPressed: viewModel.isCurrentStepValid()
                      ? () async {
                          if (docInitState.currentStep == 1) {
                            if (globalEnvelopeState.envelope.referenceNumber !=
                                    null &&
                                globalEnvelopeState
                                    .envelope.referenceNumber!.isNotEmpty) {
                              await viewModel.checkReferenceNumber(
                                  globalEnvelopeState
                                      .envelope.referenceNumber!);
                            }

                            viewModel.goToNextStep(context);
                          }

                          // it needs to move to elsewhere
                          if (docInitState.currentStep == 2) {
                            if (await viewModel.uploadDocuments()) {
                              // await viewModel.getSigners();
                              viewModel.goToNextStep(context);
                            }
                          }

                          if (docInitState.currentStep == 3) {
                            if (globalEnvelopeState.isDraft) {
                              // Check if there are any remaining dummy participants
                              final participants =
                                  globalEnvelopeState.envelope.participants ??
                                      [];
                              // final hasDummyParticipants = participants.any(
                              //     (p) =>
                              //         p.name?.startsWith('Signatory') ?? false);

                              final dummyParticipants = participants
                                  .where((item) =>
                                      (item.name?.startsWith('Signatory') ??
                                          false))
                                  .toList();

                              final hasDummyParticipants =
                                  dummyParticipants.isNotEmpty;

                              if (hasDummyParticipants) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    ErrorSnackbarWidget(
                                            message:
                                                'Please add atleast ${dummyParticipants.length} more participant${dummyParticipants.length > 1 ? 's' : ''} before proceeding')
                                        .createSnackBar());

                                return;
                              }
                            }
                            context.pushNamed('SigningDocumentPreviewPage');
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
