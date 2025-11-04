import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/add_external_participants_button_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/company_field.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/participant_textfield.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/workflow_type_info_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/company_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/participants_list_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/radio_group_widget.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CreateGroupWidget extends ConsumerStatefulWidget {
  const CreateGroupWidget({super.key});

  @override
  CreateGroupWidgetState createState() => CreateGroupWidgetState();
}

class CreateGroupWidgetState extends ConsumerState<CreateGroupWidget> {
  WorkflowType selectedWorkflowType = WorkflowType.series;
  ParticipantRole selectedRole = ParticipantRole.signer;
  int currentStep = 0;

  void goToNextStep() {
    setState(() {
      currentStep++;
    });
  }

  void goBack() {
    setState(() {
      if (currentStep > 0) {
        currentStep--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(docInitiationPageProvider);
    final viewModel = ref.read(docInitiationPageProvider.notifier);

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.8,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // H3Medium(
                  //   text: AppLocalizations.of(context)?.create_a_group ??
                  //       'Create a group',
                  // ),
                  // const SizedBox(height: 8),

                  // Progress bar
                  buildProgressBar(),

                  const SizedBox(height: 24),
                  if (currentStep == 0) buildStep1(context, ref), // First Step
                  if (currentStep == 1) buildStep2(context, ref), // Second Step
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
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButtonWidget(
                      label: AppLocalizations.of(context)?.go_back ?? 'Go back',
                      labelColor: AppColors.brandNeutral900,
                      borderColor: AppColors.brandNeutral900,
                      onPressed: () {
                        if (currentStep == 0) {
                          Navigator.of(context).pop();
                        } else {
                          goBack();
                        }
                      }),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SolidButtonWidget(
                    label: currentStep == 0
                        ? AppLocalizations.of(context)?.next ?? 'Next'
                        : AppLocalizations.of(context)?.create_group ??
                            'Create group',
                    onPressed: currentStep == 0
                        ? (viewModel.isGroupNextEnabled() ? goToNextStep : null)
                        : viewModel.isCreateGroupEnabled()
                            ? () {
                                viewModel.addGroupToEnvelope(
                                    selectedRole, selectedWorkflowType);
                                Navigator.of(context).pop();
                              }
                            : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget to build the progress bar at the top
  Widget buildProgressBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 4,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: AppColors.accentPurple400),
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Container(
            height: 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              color: currentStep == 1
                  ? AppColors.accentPurple400
                  : AppColors.accentPurple200,
            ),
          ),
        ),
      ],
    );
  }

  // Build Step 1: Group name and workflow selection
  Widget buildStep1(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Input field for Group Name
        B4Medium(
          text: AppLocalizations.of(context)?.group_details ?? 'Group details',
        ),
        const SizedBox(height: 12),
        B3Medium(
          text: AppLocalizations.of(context)?.group_name ?? 'Group name',
        ),
        const SizedBox(height: 8),

        // TextFormField for Group Name
        TextFormField(
          onChanged: (value) {
            ref.read(docInitiationPageProvider.notifier).updateGroupName(value);
          },
          initialValue:
              ref.watch(docInitiationPageProvider).newGroup.groupName ?? '',
          decoration: InputDecoration(
            hintText: AppLocalizations.of(context)?.example_group_name ??
                'e.g. Signers group',
            hintStyle: TextStyles.b3Medium(color: AppColors.brandNeutral400),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.brandNeutral300.withOpacity(0.5),
                width: 1.0,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.brandNeutral300.withOpacity(0.5),
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.brandPrimary600,
                width: 1.0,
              ),
            ),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16),
          ),
          style: TextStyles.b3Medium(),
        ),

        const SizedBox(height: 24),

        // Workflow type selection
        Row(
          children: [
            B3Medium(
              text: AppLocalizations.of(context)?.workflow_type ??
                  'Workflow type',
            ),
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

        // Workflow type radio button
        RadioGroupWidget<WorkflowType>(
          selectedValue: selectedWorkflowType,
          values: WorkflowType.values,
          onChanged: (WorkflowType? value) {
            setState(() {
              selectedWorkflowType = value!;
            });
          },
          labelBuilder: (value) {
            switch (value) {
              case WorkflowType.series:
                return AppLocalizations.of(context)?.serial ?? 'Serial';
              case WorkflowType.parallel:
                return AppLocalizations.of(context)?.parallel ?? 'Parallel';
            }
          },
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  // Build Step 2: Add Participants
  Widget buildStep2(BuildContext context, WidgetRef ref) {
    final selectedCompany =
        ref.watch(docInitiationPageProvider).selectedCompany;
    final selectedGroupParticipants =
        ref.watch(docInitiationPageProvider).newGroup.participants;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        B4Medium(
          text: AppLocalizations.of(context)?.add_participants ??
              'Add participants',
        ),
        const SizedBox(height: 12),

        // Role Selection Section
        B3Medium(
          text: AppLocalizations.of(context)?.role ?? 'Role',
        ),
        const SizedBox(height: 8),
        RadioGroupWidget<ParticipantRole>(
          selectedValue: selectedRole,
          values: ParticipantRole.values,
          onChanged: (ParticipantRole? value) {
            setState(() {
              selectedRole = value!;
            });
          },
          labelBuilder: (value) {
            switch (value) {
              case ParticipantRole.signer:
                return AppLocalizations.of(context)?.signer ?? 'Signer';
              case ParticipantRole.reviewer:
                return AppLocalizations.of(context)?.reviewer ?? 'Reviewer';
              case ParticipantRole.ccRecipient:
                return AppLocalizations.of(context)?.cc_recipient ??
                    'CC Recipient';
            }
          },
        ),
        const SizedBox(height: 24),

        // Company Dropdown Field

        CompanyField(
          company: selectedCompany ?? const CompanyEntity(),
        ),
        const SizedBox(height: 20),

        // Divider to visually separate sections
        const Divider(
          color: AppColors.brandNeutral200,
          thickness: 1,
        ),
        const SizedBox(height: 20),

        // Participant Search Field
        ParticipantTextfield(isGroup: true, role: selectedRole),

        const SizedBox(height: 24),

        const AddExternalParticipantsButtonWidget(addToGroup: true),

        const SizedBox(height: 24),

        if (selectedGroupParticipants.isNotEmpty)
          ParticipantsListWidget(
            participants: selectedGroupParticipants,
            selectedParticipants: selectedGroupParticipants,
            isGroup: true,
          ),
      ],
    );
  }
}
