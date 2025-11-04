import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EstampingEnvelopeDetailsFooterWidget extends ConsumerWidget {
  final int currentStep;
  final int totalSteps;

  const EstampingEnvelopeDetailsFooterWidget({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final globalEnvelopeViewModel = ref.watch(globalEnvelopeProvider.notifier);

    final getFullDetails =
        globalEnvelopeState.envelope.participants?.map((participant) {
              return {
                'mobile': participant.mobile,
                'panNumber': participant.panNumber,
                'partyConstitution': participant.partyConstitution,
                'docType': participant.docType,
                'relationOfParty': participant.relationOfParty,
              };
            }).toList() ??
            [];

    final isValidParticipant = getFullDetails.every((details) {
      return details['mobile'] != null &&
          details['mobile'].toString().trim().isNotEmpty &&
          details['panNumber'] != null &&
          details['panNumber'].toString().trim().isNotEmpty &&
          details['partyConstitution'] != null &&
          details['partyConstitution'].toString().trim().isNotEmpty &&
          details['docType'] != null &&
          details['docType'].toString().trim().isNotEmpty &&
          details['relationOfParty'] != null &&
          details['relationOfParty'].toString().trim().isNotEmpty;
    });

    final getEnvelopeDetails =
        globalEnvelopeState.envelope.documents?.map((doc) {
              return {
                'articleCode': doc.articleCode,
                'stampDutyAmount': doc.stampDutyAmount,
                'considerationPrice': doc.considerationPrice,
              };
            }).toList() ??
            [];

    final envelopeEntityDetails = [
      globalEnvelopeState.envelope.firstPartyName,
      globalEnvelopeState.envelope.secondPartyName,
      globalEnvelopeState.envelope.stateName,
      globalEnvelopeState.envelope.description,
      globalEnvelopeState.envelope.contract,
    ];

    final getEnvelopeDetailsValid = getEnvelopeDetails.every((details) {
      return details['articleCode'] != null &&
          details['articleCode'].toString().trim().isNotEmpty &&
          details['stampDutyAmount'] != null &&
          details['stampDutyAmount'].toString().trim().isNotEmpty &&
          details['considerationPrice'] != null &&
          details['considerationPrice'].toString().trim().isNotEmpty;
    });

    final envelopeEntityDetailsValid = envelopeEntityDetails.every((detail) {
      return detail != null && detail.toString().trim().isNotEmpty;
    });

    //loan details

    final loanDetails = globalEnvelopeState.loanDetails;

    final getLoanDetails = {
      'loanNo': loanDetails.loanNo,
      'sanctionNo': loanDetails.sanctionNo,
      'registrationType': loanDetails.registrationType,
      'installmentAmount': loanDetails.installmentAmount,
      'sanctionDate': loanDetails.sanctionDate,
      'rateOfInterest': loanDetails.rateOfInterest,
      'accountStatus': loanDetails.accountStatus,
      'fundingStatus': loanDetails.fundingStatus,
      'loanTenure': loanDetails.loanTenure,
      'facilityNameOfTheLoan': loanDetails.facilityNameOfTheLoan,
      'creditSubType': loanDetails.creditSubType,
      'sanctionAmount': loanDetails.sanctionAmount,
    };

    final isLoanDetailsValid = getLoanDetails['loanNo'] != null &&
        getLoanDetails['loanNo'].toString().trim().isNotEmpty &&
        getLoanDetails['sanctionNo'] != null &&
        getLoanDetails['sanctionNo'].toString().trim().isNotEmpty &&
        getLoanDetails['registrationType'] != null &&
        getLoanDetails['registrationType'].toString().trim().isNotEmpty &&
        getLoanDetails['installmentAmount'] != null &&
        getLoanDetails['installmentAmount'].toString().trim().isNotEmpty &&
        getLoanDetails['sanctionDate'] != null &&
        getLoanDetails['sanctionDate'].toString().trim().isNotEmpty &&
        getLoanDetails['rateOfInterest'] != null &&
        getLoanDetails['rateOfInterest'].toString().trim().isNotEmpty &&
        getLoanDetails['accountStatus'] != null &&
        getLoanDetails['accountStatus'].toString().trim().isNotEmpty &&
        getLoanDetails['fundingStatus'] != null &&
        getLoanDetails['fundingStatus'].toString().trim().isNotEmpty &&
        getLoanDetails['loanTenure'] != null &&
        getLoanDetails['loanTenure'].toString().trim().isNotEmpty &&
        getLoanDetails['facilityNameOfTheLoan'] != null &&
        getLoanDetails['facilityNameOfTheLoan'].toString().trim().isNotEmpty &&
        getLoanDetails['creditSubType'] != null &&
        getLoanDetails['creditSubType'].toString().trim().isNotEmpty &&
        getLoanDetails['sanctionAmount'] != null &&
        getLoanDetails['sanctionAmount'].toString().trim().isNotEmpty;

    final isValid = getEnvelopeDetailsValid && envelopeEntityDetailsValid;

    // final isButtonEnabled = globalEnvelopeState.estampingDetailsCurrentStep ==
    //         globalEnvelopeState.estampingDetailsTotalSteps
    //     ? isValidParticipant
    //     : isValid;
    final isButtonEnabled = globalEnvelopeState.estampingDetailsCurrentStep == 1
        ? isValid
        : globalEnvelopeState.estampingDetailsCurrentStep == 2
            ? isValidParticipant
            : globalEnvelopeState.estampingDetailsCurrentStep == 3
                ? isLoanDetailsValid
                : false;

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
              Expanded(
                child: OutlinedButtonWidget(
                  label: AppLocalizations.of(context)?.go_back ?? 'Go back',
                  labelColor: AppColors.brandNeutral900,
                  borderColor: AppColors.brandNeutral900,
                  onPressed: currentStep == 1
                      ? () {
                          context.pop();
                        }
                      : () {
                          globalEnvelopeViewModel
                              .goToPreviousEstampingDetailsPage();
                        },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SolidButtonWidget(
                  isEnabled: isButtonEnabled,
                  label: globalEnvelopeState.estampingDetailsCurrentStep ==
                          globalEnvelopeState.estampingDetailsTotalSteps
                      ? AppLocalizations.of(context)?.proceed ?? 'Proceed'
                      : AppLocalizations.of(context)?.next ?? 'Next',
                  onPressed: isButtonEnabled
                      ? () {
                          globalEnvelopeViewModel
                              .goToNextEstampingDetailsPage(context);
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
