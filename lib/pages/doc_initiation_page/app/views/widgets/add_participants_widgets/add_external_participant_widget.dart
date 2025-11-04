import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alphabetic_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/radio_group_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/add_participants_widgets/workflow_type_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ExternalParticipantsWidget extends ConsumerStatefulWidget {
  final bool addToGroup;

  const ExternalParticipantsWidget({
    Key? key,
    required this.addToGroup,
  }) : super(key: key);

  @override
  ExternalParticipantsWidgetState createState() =>
      ExternalParticipantsWidgetState();
}

class ExternalParticipantsWidgetState
    extends ConsumerState<ExternalParticipantsWidget> {
  WorkflowType selectedWorkflowType = WorkflowType.series;
  ParticipantRole selectedRole = ParticipantRole.signer;

  // Store the participant's name and email in state
  String participantName = '';
  String participantEmail = '';

  String? mobileNumber;
  String? companyName;
  String? identificationNumber;

  // NEW: local e-mail validity flag
  bool _isEmailValid = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(docInitiationPageProvider);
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
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          color: Colors.transparent,
                          padding: const EdgeInsets.only(right: 16, bottom: 16),
                          child: SvgPicture.asset(
                            AppIcons.leftArrowIcon,
                            width: 24,
                            height: 24,
                            colorFilter: const ColorFilter.mode(
                              AppColors.brandNeutral900,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                      H3Medium(
                        text: AppLocalizations.of(context)
                                ?.external_participants ??
                            'External participants',
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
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
                          return 'Serial';
                        case WorkflowType.parallel:
                          return 'Parallel';
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                  B3Medium(text: AppLocalizations.of(context)?.role ?? 'Role'),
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
                          return AppLocalizations.of(context)?.signer ??
                              'Signer';
                        case ParticipantRole.reviewer:
                          return AppLocalizations.of(context)?.reviewer ??
                              'Reviewer';
                        case ParticipantRole.ccRecipient:
                          return AppLocalizations.of(context)?.cc_recipient ??
                              'CC Recipient';
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                  B3Medium(
                    text: AppLocalizations.of(context)?.participant_name ??
                        'Participant name',
                  ),
                  const SizedBox(height: 8),
                  AlphabeticTextfieldWidget(
                    hintText: AppLocalizations.of(context)?.user_name_ex ??
                        'e.g. John Doe',
                    onTextChanged: (value) {
                      setState(() {
                        participantName = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  B3Medium(
                    text: AppLocalizations.of(context)?.participant_email ??
                        'Participant email',
                  ),
                  const SizedBox(height: 8),
                  EmailTextFieldWidget(
                    onTextChanged: (value) {
                      setState(() {
                        participantEmail = value;
                        _isEmailValid = EmailValidator.isValid(value);
                      });
                      viewModel.resetExternalParticipantExists();
                    },
                    onBlurred: (_) {
                      setState(() {
                        _isEmailValid =
                            EmailValidator.isValid(participantEmail);
                      });
                    },
                  ),
                  if (state.externalParticipantExists)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset(
                          AppIcons.infoIcon,
                          height: 16.0,
                          width: 16.0,
                          colorFilter: const ColorFilter.mode(
                            AppColors.stateRed600,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 4.0),
                        Flexible(
                          child: B4Medium(
                            text: AppLocalizations.of(context)
                                    ?.this_adhoc_user_already_exists ??
                                'This adhoc user already exists',
                            color: AppColors.stateRed600,
                            softWrap: true,
                            overflow: TextOverflow.visible,
                          ),
                        ),
                      ],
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
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: SizedBox(
              width: double.maxFinite,
              child: SolidButtonWidget(
                isLoading: state.isLoading,
                label: AppLocalizations.of(context)?.add ?? 'Add',
                onPressed: viewModel.canAddExternalParticipant(
                          participantName,
                          participantEmail,
                        ) &&
                        _isEmailValid
                    ? () async {
                        final added = await viewModel.addExternalParticipant(
                          participantName,
                          participantEmail,
                          selectedRole,
                          selectedWorkflowType,
                          widget.addToGroup,
                          context,
                          ref,
                        );
                        if (added) {
                          Navigator.of(context).pop();
                        }
                      }
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Optional registration form (unchanged – left here for completeness)
  // -------------------------------------------------------------------------
  Widget optionalRegistrationFormWidget(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsetsDirectional.all(16),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.brandNeutral200,
          style: BorderStyle.solid,
          width: 1.0,
        ),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              B4Medium(
                text: AppLocalizations.of(context)!.mobile ?? 'Mobile',
              ),
              const SizedBox(height: 8),
              NumericTextfieldWidget(
                hintText: 'e.g. 9876543210',
                onTextChanged: (value) {
                  mobileNumber = value;
                },
              ),
              B4Medium(
                text: AppLocalizations.of(context)!.company ?? 'Company',
              ),
              const SizedBox(height: 8),
              AlphaNumericTextfieldWidget(
                hintText: 'e.g. XYZ ltd',
                onTextChanged: (value) {
                  companyName = value;
                },
              ),
              B4Medium(
                text: AppLocalizations.of(context)!.identification_number ??
                    'Identification number',
              ),
              const SizedBox(height: 8),
              NumericTextfieldWidget(
                hintText: 'e.g. 123456789012',
                onTextChanged: (value) {
                  identificationNumber = value;
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
