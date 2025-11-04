import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_datepicker/app/views/textfield_datepicker.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EstampingEnvelopeDetailsStep3Widget extends ConsumerWidget {
  const EstampingEnvelopeDetailsStep3Widget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(documentPreviewPageProvider.notifier);
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: B3Medium(
                    text: AppLocalizations.of(context)?.loan_number ??
                        'Loan Number',
                  ),
                ),
                NumericTextfieldWidget(
                  initialText: globalEnvelopeState.loanDetails.loanNo ?? '',
                  onTextChanged: (loanNo) {
                    viewModel.updateLoanNo(loanNo);
                  },
                  hasClearTextButton: true,
                  enabled: true,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: B3Medium(
                    text: AppLocalizations.of(context)?.sanction_number ??
                        'Sanction Number',
                  ),
                ),
                NumericTextfieldWidget(
                  initialText: globalEnvelopeState.loanDetails.sanctionNo ?? '',
                  onTextChanged: (sanctionNo) {
                    viewModel.updateSanctionNo(sanctionNo);
                  },
                  hasClearTextButton: true,
                  enabled: true,
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextfieldDropdown<String>(
              label: AppLocalizations.of(context)?.registration_type ??
                  'Registration type',
              hintText: AppLocalizations.of(context)?.select ?? 'Select',
              bottomSheetHeader:
                  AppLocalizations.of(context)?.registration_type ??
                      'Registration type',
              selectedItem:
                  globalEnvelopeState.loanDetails.registrationType ?? 'Select',
              items: ['Individual loan', 'Non-Individual loan'],
              onItemSelected: (registrationType) {
                viewModel.updateRegistrationType(registrationType);
              },
              getDisplayText: (item) => item,
              isDisabled: false,
            ),
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: B3Medium(
                    text: AppLocalizations.of(context)?.installment_amount ??
                        'Installment amount',
                  ),
                ),
                NumericTextfieldWidget(
                  initialText: globalEnvelopeState.loanDetails.installmentAmount
                          ?.toString() ??
                      '',
                  onTextChanged: (installmentAmount) {
                    viewModel.updateInstallmentAmount(installmentAmount);
                  },
                  hasClearTextButton: true,
                  enabled: true,
                  leadingIconPath: AppIcons.rupeeicon,
                  leadingIconSize: 16.0,
                  isDecimalAllowed: true,
                )
              ],
            ),
            const SizedBox(height: 12),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: B3Medium(
                    text: 'Sanction Amount',
                  ),
                ),
                NumericTextfieldWidget(
                  initialText:
                      globalEnvelopeState.loanDetails.sanctionAmount ?? '',
                  onTextChanged: (sanctionAmount) {
                    viewModel.updateSanctionAmount(sanctionAmount);
                  },
                  hasClearTextButton: true,
                  enabled: true,
                  leadingIconPath: AppIcons.rupeeicon,
                  leadingIconSize: 16.0,
                  isDecimalAllowed: true,
                )
              ],
            ),
            const SizedBox(height: 12),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextfieldDatepicker(
                  label: AppLocalizations.of(context)?.sanction_date ??
                      'Sanction Date',
                  hintText: '',
                  value: globalEnvelopeState.loanDetails.sanctionDate,
                  onChanged: (DateTime date) =>
                      viewModel.updateSanctionDate(date),
                ),
              ],
            ),

            //rate of interest
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: B3Medium(
                    text: AppLocalizations.of(context)?.rate_of_interest ??
                        'Rate of interest',
                  ),
                ),
                NumericTextfieldWidget(
                  initialText: globalEnvelopeState.loanDetails.rateOfInterest
                          ?.toString() ??
                      '',
                  onTextChanged: (rateOfInterest) {
                    viewModel.updateRateOfInterest(rateOfInterest);
                  },
                  hasClearTextButton: true,
                  enabled: true,
                  trailingIconPath: AppIcons.percentageIcon,
                  isDecimalAllowed: true,
                ),
              ],
            ),

            TextfieldDropdown<String>(
              label: AppLocalizations.of(context)?.account_status ??
                  'Account status',
              hintText: AppLocalizations.of(context)?.select ?? 'Select',
              bottomSheetHeader: AppLocalizations.of(context)?.account_status ??
                  'Account status',
              selectedItem:
                  globalEnvelopeState.loanDetails.accountStatus ?? 'Select',
              items: ['Open', 'Closed', 'Assigned'],
              onItemSelected: (accountStatus) {
                viewModel.updateAccountStatus(accountStatus);
              },
              getDisplayText: (accountStatus) => accountStatus,
              isDisabled: false,
            ),
            const SizedBox(height: 20),

            TextfieldDropdown<String>(
              label: AppLocalizations.of(context)?.funding_status ??
                  'Funding status',
              hintText: AppLocalizations.of(context)?.select ?? 'Select',
              bottomSheetHeader: AppLocalizations.of(context)?.funding_status ??
                  'Funding status',
              selectedItem:
                  globalEnvelopeState.loanDetails.fundingStatus ?? 'Select',
              items: ['Funded', 'Non-funded'],
              onItemSelected: (fundingStatus) {
                viewModel.updateFundingStatus(fundingStatus);
              },
              getDisplayText: (fundingStatus) => fundingStatus,
              isDisabled: false,
            ),
            const SizedBox(height: 20),

            //Loan tenure in months
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: B3Medium(
                    text: AppLocalizations.of(context)?.loan_tenure_in_months ??
                        'Loan tenure in months',
                  ),
                ),
                NumericTextfieldWidget(
                  initialText:
                      globalEnvelopeState.loanDetails.loanTenure?.toString() ??
                          '',
                  onTextChanged: (loanTenure) {
                    viewModel.updateLoanTenure(loanTenure);
                  },
                  hasClearTextButton: true,
                  enabled: true,
                ),
              ],
            ),

            // Facility Name of the loan
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: B3Medium(
                    text: AppLocalizations.of(context)
                            ?.facility_name_of_the_loan ??
                        'Facility name of the loan',
                  ),
                ),
                AlphaNumericTextfieldWidget(
                  initialText:
                      globalEnvelopeState.loanDetails.facilityNameOfTheLoan ??
                          '',
                  onTextChanged: (facilityNameOfTheLoan) {
                    viewModel
                        .updateFacilityNameOfTheLoan(facilityNameOfTheLoan);
                  },
                  hasClearTextButton: true,
                  enabled: true,
                ),
              ],
            ),

            // Credit Sub-Type Dropdown
            TextfieldDropdown<String>(
              label: AppLocalizations.of(context)?.credit_sub_type ??
                  'Credit sub type',
              hintText: AppLocalizations.of(context)?.select ?? 'Select',
              bottomSheetHeader:
                  AppLocalizations.of(context)?.credit_sub_type ??
                      'Credit sub type',
              selectedItem:
                  globalEnvelopeState.loanDetails.creditSubType ?? 'Select',
              items: const [
                'Credit facility',
                'Property buyer',
                'NPL',
                'GRNT',
                'MFNL',
                'GOLD',
                'AGRL',
                'JLGL',
                'SHGL'
              ],
              onItemSelected: (creditSubType) {
                viewModel.updateCreditSubType(creditSubType);
              },
              getDisplayText: (creditSubType) => creditSubType,
              isDisabled: false,
            ),
          ],
        ),
      ),
    );
  }
}
