import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alphabetic_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_datepicker/app/views/textfield_datepicker.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class EstampingEnvelopeDetailsParticipantWidget extends ConsumerWidget {
  final ParticipantEntity participant;
  const EstampingEnvelopeDetailsParticipantWidget({
    super.key,
    required this.participant,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(globalEnvelopeProvider.notifier);
    final state = ref.watch(globalEnvelopeProvider);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12.0),
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextfieldDropdown<String>(
                  bottomSheetHeader: AppLocalizations.of(context)
                          ?.legal_constitution_of_the_party ??
                      'Legal constitution of the party',
                  label: AppLocalizations.of(context)
                          ?.legal_constitution_of_the_party ??
                      'Legal constitution of the party',
                  hintText: AppLocalizations.of(context)?.resident_individual ??
                      'Resident Individual',
                  selectedItem: participant.partyConstitution ?? "",
                  items: [
                    AppLocalizations.of(context)?.resident_individual ??
                        "Resident Individual",
                    AppLocalizations.of(context)?.public_ltd ?? "Public Ltd",
                    AppLocalizations.of(context)?.private_ltd ?? "Private Ltd",
                    AppLocalizations.of(context)?.llp ?? "LLP",
                    AppLocalizations.of(context)?.proprietorship ??
                        "Proprietorship",
                    AppLocalizations.of(context)?.partnership ?? "Partnership",
                    AppLocalizations.of(context)?.entity_created_by_statute ??
                        "Entity Created by Statute",
                    AppLocalizations.of(context)?.trust ?? "Trust",
                    AppLocalizations.of(context)?.huf ?? "HUF",
                    AppLocalizations.of(context)?.co_op_society ??
                        "Co-op Society",
                    AppLocalizations.of(context)?.association_of_persons ??
                        "Association of Persons",
                    AppLocalizations.of(context)?.government ?? "Government",
                    AppLocalizations.of(context)?.self_help_group ??
                        "Self Help Group",
                    AppLocalizations.of(context)?.non_resident ??
                        "Non-Resident",
                    AppLocalizations.of(context)?.foreign_company ??
                        "Foreign Company"
                  ],
                  onItemSelected: (value) {
                    viewModel.updateConstitutionParty(value, participant);
                  },
                  getDisplayText: (value) => value,
                  isDisabled: false,
                ),
                const SizedBox(height: 20.0),
                TextfieldDropdown<String>(
                  bottomSheetHeader: 'Relationship of Party',
                  label: 'Relationship of Party',
                  hintText: 'Creditor',
                  selectedItem: participant.relationOfParty ?? "",
                  items: const [
                    "Creditor",
                    "Debtor",
                    "Guarantor",
                    "Co-Obligant",
                    "Security",
                    "Assignee",
                  ],
                  onItemSelected: (value) {
                    viewModel.updateRelationOfParty(value, participant);
                  },
                  getDisplayText: (value) => value,
                  isDisabled: false,
                ),
                const SizedBox(height: 20.0),
                B3Medium(
                  text: AppLocalizations.of(context)?.contact_person_name ??
                      "Contact person name*",
                ),
                const SizedBox(height: 8),
                AlphabeticTextfieldWidget(
                  hintText:
                      AppLocalizations.of(context)?.example_contact_name ??
                          'Naveen Ejanthkar',
                  initialText: participant.name == 'ME'
                      ? ref.watch(authProvider).user!.name!
                      : participant.name!,
                  onTextChanged: (value) {
                    viewModel.updatePerticipantName(value, participant);
                  },
                  hasClearTextButton: true,
                  readOnly: true,
                  enabled: false,
                ),
                const SizedBox(height: 20.0),
                B3Medium(
                  text: AppLocalizations.of(context)?.mobile ?? "Mobile",
                ),
                const SizedBox(height: 8),
                NumericTextfieldWidget(
                  hintText: AppLocalizations.of(context)?.example_mobile ??
                      'e.g. 1234567890',
                  initialText: '',
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(10),
                  ],
                  onTextChanged: (value) {
                    viewModel.updateMobile(value, participant);
                  },
                  hasClearTextButton: true,
                  enabled: true,
                ),
                if (!RegExp(r'^[0-9]').hasMatch(state.envelope.participants!
                        .firstWhere((p) => p.email == participant.email)
                        .mobile ??
                    ''))
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppIcons.infoIcon,
                        width: 16,
                        height: 16,
                        colorFilter: const ColorFilter.mode(
                            AppColors.stateRed600, BlendMode.srcIn),
                      ),
                      const SizedBox(width: 4),
                      B3Medium(
                        text: 'Please enter valid Mobile number',
                        color: AppColors.stateRed600,
                      ),
                    ],
                  ),
                const SizedBox(height: 20.0),
                B3Medium(
                  text: AppLocalizations.of(context)?.email_id ?? "Email Id",
                ),
                const SizedBox(height: 8),
                EmailTextFieldWidget(
                  hintText: AppLocalizations.of(context)?.example_email ??
                      'adhoctest7@gmail.com',
                  initialText: participant.email ?? '',
                  onTextChanged: (value) {},
                  hasClearTextButton: true,
                  readOnly: true,
                  enabled: false,
                ),
                const SizedBox(height: 20.0),
                TextfieldDropdown<String>(
                  bottomSheetHeader: AppLocalizations.of(context)
                          ?.officially_valid_document_type ??
                      'Officially valid document type',
                  label: AppLocalizations.of(context)
                          ?.officially_valid_document_type ??
                      'Officially valid document type',
                  hintText: AppLocalizations.of(context)?.pan ?? 'PAN',
                  selectedItem: participant.docType ?? '',
                  items: [
                    AppLocalizations.of(context)?.pan ?? "PAN",
                    AppLocalizations.of(context)?.driving_license ??
                        "Driving License",
                    AppLocalizations.of(context)?.voter_id ?? "Voter Id",
                    AppLocalizations.of(context)?.passport ?? "Passport",
                    AppLocalizations.of(context)?.others ?? "Others"
                  ],
                  onItemSelected: (value) {
                    viewModel.updateDocType(value, participant);
                  },
                  getDisplayText: (value) => value,
                  isDisabled: false,
                ),
                const SizedBox(height: 20.0),
                B3Medium(
                  text:
                      AppLocalizations.of(context)?.pan_number ?? "PAN Number",
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 43,
                  child: TextField(
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context)?.example_pan ??
                            'e.g. ABCDE7654F',
                        hintStyle: TextStyles.b3Medium(
                          color: AppColors.brandNeutral400,
                        ), // Grey hint text
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 0, horizontal: 8.0), // Reduces height
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: AppColors.brandNeutral400,
                            width: 1.0,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: AppColors.brandNeutral400,
                            width: 1.0,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: AppColors.brandPrimary600,
                            width: 1.0,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: AppColors.stateRed400,
                            width: 1.0,
                          ),
                        ),
                      ),
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(
                            10), // Limit to 10 characters
                        FilteringTextInputFormatter.allow(RegExp(
                            r'[a-zA-Z0-9]')), // Only allow letters & numbers
                      ],
                      textCapitalization: TextCapitalization
                          .characters, // Forces uppercase input
                      style:
                          TextStyles.b3Medium(), // Reduce text size if needed
                      onChanged: (value) {
                        print('PAN Updated: ${value.toUpperCase()}');
                        viewModel.updatePanNumber(value, participant);
                      },
                      enabled: true),
                ),
                // AlphaNumericTextfieldWidget(
                //   hintText: AppLocalizations.of(context)?.example_pan ??
                //       'e.g. ABCDE7654F',
                //   initialText: participant.panNumber?.toUpperCase() ?? '',
                //   textCapitalization: TextCapitalization.characters,
                //   inputFormatters: [
                //     LengthLimitingTextInputFormatter(
                //         10), // Limit total length to 10 characters
                //     FilteringTextInputFormatter.allow(RegExp(
                //         r'[a-zA-Z0-9]')), // Allow uppercase letters and numbers
                //   ],
                //   onTextChanged: (value) {
                //     print('pan updated: ${value.toUpperCase()}');
                //     value = value.toUpperCase();

                //     viewModel.updatePanNumber(value, participant);
                //   },
                //   hasClearTextButton: true,
                //   enabled: true,
                // ),
                if (!RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(state
                        .envelope.participants!
                        .firstWhere((p) => p.email == participant.email)
                        .panNumber ??
                    ''))
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppIcons.infoIcon,
                        width: 16,
                        height: 16,
                        colorFilter: const ColorFilter.mode(
                            AppColors.stateRed600, BlendMode.srcIn),
                      ),
                      const SizedBox(width: 4),
                      B3Medium(
                        text: 'Please enter valid PAN number',
                        color: AppColors.stateRed600,
                      ),
                    ],
                  ),
                const SizedBox(height: 20.0),
                TextfieldDatepicker(
                  label: AppLocalizations.of(context)?.date_of_birth ??
                      'Date of birth',
                  hintText:
                      AppLocalizations.of(context)?.example_date_of_birth ??
                          '2001-01-02',
                  value: DateTime.tryParse(participant.dateOfBirth ?? ''),
                  onChanged: (date) {
                    viewModel.updateDateOfBirth(
                        date.toIso8601String().split('T')[0], participant);
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
