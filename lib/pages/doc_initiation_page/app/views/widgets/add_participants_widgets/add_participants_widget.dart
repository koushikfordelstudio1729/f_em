import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/add_external_participants_button_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/participant_textfield.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/participants_list_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/radio_group_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/workflow_type_info_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/company_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AddParticipantsWidget extends ConsumerStatefulWidget {
  const AddParticipantsWidget({super.key});

  @override
  AddParticipantsWidgetState createState() => AddParticipantsWidgetState();
}

class AddParticipantsWidgetState extends ConsumerState<AddParticipantsWidget> {
  WorkflowType selectedSigningFlowType = WorkflowType.series;
  ParticipantRole selectedRole = ParticipantRole.signer;

  CompanyEntity? selectedCompany;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(docInitiationPageProvider);
    final viewModel = ref.read(docInitiationPageProvider.notifier);
    final selectedParticipants = state.selectedParticipants ?? [];

    // Check if there are participants selected
    final bool hasParticipants = selectedParticipants.isNotEmpty;

    bool canAdd() {
      return hasParticipants;
    }

    return Stack(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.8,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      H3Medium(
                          text:
                              AppLocalizations.of(context)?.add_participants ??
                                  'Add participants'),
                      const SizedBox(height: 28),
                      Row(
                        children: [
                          B3Medium(
                              text:
                                  AppLocalizations.of(context)?.workflow_type ??
                                      'Workflow type'),
                          const SizedBox(width: 4),
                          GestureDetector(
                            onTap: () {
                              openCustomBottomSheet(
                                context: context,
                                child: const WorkflowTypeInfoWidget(),
                              );
                            },
                            child: SvgPicture.asset(
                              AppIcons.infoIcon,
                              width: 16,
                              height: 16,
                              colorFilter: const ColorFilter.mode(
                                AppColors.brandNeutral500,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      RadioGroupWidget<WorkflowType>(
                        selectedValue: selectedSigningFlowType,
                        values: WorkflowType.values,
                        onChanged: (WorkflowType? value) {
                          setState(() {
                            selectedSigningFlowType = value!;
                          });
                        },
                        labelBuilder: (value) {
                          switch (value) {
                            case WorkflowType.series:
                              return AppLocalizations.of(context)?.serial ??
                                  'Serial';
                            case WorkflowType.parallel:
                              return AppLocalizations.of(context)?.parallel ??
                                  'Parallel';
                          }
                        },
                      ),
                      const SizedBox(height: 24),
                      B3Medium(
                          text: AppLocalizations.of(context)?.role ?? 'Role'),
                      const SizedBox(height: 8),
                      RadioGroupWidget<ParticipantRole>(
                        selectedValue: selectedRole,
                        values: ParticipantRole.values,
                        onChanged: (ParticipantRole? value) {
                          // Only allow changes if no participants are selected
                          if (!hasParticipants) {
                            setState(() {
                              selectedRole = value!;
                            });
                          }
                        },
                        // Set enabled to false if participants exist
                        enabled: !hasParticipants,
                        labelBuilder: (value) {
                          switch (value) {
                            case ParticipantRole.signer:
                              return AppLocalizations.of(context)?.signer ??
                                  'Signer';
                            case ParticipantRole.reviewer:
                              return AppLocalizations.of(context)?.reviewer ??
                                  'Reviewer';
                            case ParticipantRole.ccRecipient:
                              return AppLocalizations.of(context)
                                      ?.cc_recipient ??
                                  'CC Recipient';
                          }
                        },
                      ),
                      const SizedBox(height: 32),
                      ParticipantTextfield(role: selectedRole),
                      const SizedBox(height: 24),
                      const AddExternalParticipantsButtonWidget(
                          addToGroup: false),
                      const SizedBox(height: 24),
                      if (hasParticipants)
                        ParticipantsListWidget(
                          participants: selectedParticipants,
                          selectedParticipants: selectedParticipants,
                          isGroup: false,
                        ),
                    ],
                  ),
                ),
              ),
              Container(
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Color.fromRGBO(28, 100, 242, 0.06),
                      blurRadius: 16,
                      spreadRadius: 0,
                      offset: Offset(0, -8),
                    ),
                  ],
                ),
                padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                child: SizedBox(
                  width: double.maxFinite,
                  child: SolidButtonWidget(
                    label: AppLocalizations.of(context)?.add ?? 'Add',
                    onPressed: canAdd()
                        ? () {
                            viewModel.addParticipantsDetailsToEnvelope(
                                selectedSigningFlowType, selectedRole, ref);
                            Navigator.of(context).pop();
                          }
                        : null, // Disable button if no participants are selected
                  ),
                ),
              ),
            ],
          ),
        ),
        if (state.isLoading) const Positioned.fill(child: BackdropLoader()),
      ],
    );
  }
}
