import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_accordion.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/e_stamping_states_entities.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_envelope_details_documents_widget.dart';

class ContractType {
  final String contractNumber;
  final String contractValue;

  const ContractType(
      {required this.contractNumber, required this.contractValue});
}

class EstampingEnvelopeDetailsStep1Widget extends ConsumerStatefulWidget {
  const EstampingEnvelopeDetailsStep1Widget({super.key});

  @override
   _EstampingEnvelopeDetailsStep1WidgetState createState() => _EstampingEnvelopeDetailsStep1WidgetState();
}

class _EstampingEnvelopeDetailsStep1WidgetState extends ConsumerState<EstampingEnvelopeDetailsStep1Widget> {
  @override
  void initState() {
    super.initState();
    
    // Run after first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final globalEnvelopeState = ref.read(globalEnvelopeProvider);
      final participants = globalEnvelopeState.envelope.participants ?? [];
      final viewModel = ref.read(documentPreviewPageProvider.notifier);
      
      if (participants.isNotEmpty) {
        // Update first party name
        if (participants[0].name == 'ME') {
          viewModel.updateFirstPartyName(ref.read(authProvider).user!.name!);
        } else {
          viewModel.updateFirstPartyName(participants[0].name!);
        }
        
        // Update second party name
        if (participants.length > 1) {
          if (participants[1].name == 'ME') {
            viewModel.updateSecondPartyName(ref.read(authProvider).user!.name!);
          } else {
            viewModel.updateSecondPartyName(participants[1].name!);
          }
        }

        viewModel.updateDescription('Agreements');
      }
    });
  }
    @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(documentPreviewPageProvider.notifier);
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final participants = globalEnvelopeState.envelope.participants ?? [];


    final contractTypeList = [
      const ContractType(contractNumber: "4", contractValue: 'Operational'),
      const ContractType(contractNumber: "1", contractValue: 'Financial'),
    ];

    final documents = globalEnvelopeState.envelope.documents ?? [];
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextfieldDropdown<ContractType>(
              label: AppLocalizations.of(context)?.type_of_contract ??
                  'Type of contract',
              hintText:
                  AppLocalizations.of(context)?.operational ?? 'Operational',
              bottomSheetHeader: AppLocalizations.of(context)?.contract_type ??
                  "Contract type",
              selectedItem:
                  globalEnvelopeState.envelope.contract ?? contractTypeList[0],
              items: contractTypeList,
              onItemSelected: (contract) {
                viewModel.updateContract(contract);
              },
              getDisplayText: (contract) => contract.contractValue,
              isDisabled: false,
            ),
            const SizedBox(height: 20),
            B3Medium(
              text: AppLocalizations.of(context)?.first_party_name ??
                  "First party name",
            ),
            const SizedBox(height: 8),
            AlphaNumericTextfieldWidget(
              hintText: 'First party name',
              initialText: participants[0].name == 'ME'? ref.watch(authProvider).user!.name! : participants[0].name!,
              
              onTextChanged: (value) {
                
                viewModel.updateFirstPartyName(value);
              },
              hasClearTextButton: true,
              enabled: true,
            ),
            const SizedBox(height: 12),
            B3Medium(
              text: AppLocalizations.of(context)?.second_party_name ??
                  "Second party name",
            ),
            const SizedBox(height: 8),
            AlphaNumericTextfieldWidget(
              hintText:
                  AppLocalizations.of(context)?.example_second_party_name ??
                      'eMudhra Ltd',
              initialText: participants.length > 1 ? (participants[1].name == 'ME' ? ref.watch(authProvider).user!.name! : participants[1].name ?? ''): '',
              onTextChanged: (secondPartyName) {
                
                viewModel.updateSecondPartyName(secondPartyName);
              },
              hasClearTextButton: true,
              enabled: true,
            ),
            const SizedBox(height: 12),
            TextfieldDropdown<EstampingStateEntity>(
              label: AppLocalizations.of(context)?.state ?? 'State',
              bottomSheetHeader:
                  AppLocalizations.of(context)?.states ?? "States",
              hintText: AppLocalizations.of(context)?.select ?? 'Select',
              selectedItem: globalEnvelopeState.estampingStates.firstWhere(
                (state) =>
                    state.stateCode == globalEnvelopeState.envelope.stateName,
                orElse: () =>
                    const EstampingStateEntity(stateName: '', stateCode: ''),
              ),
              items: globalEnvelopeState.estampingStates,
              onItemSelected: (stateEntity) {
                viewModel.updateStateName(stateEntity.stateCode);
              },
              getDisplayText: (stateEntity) => stateEntity.stateName,
              isDisabled: false,
            ),
            const SizedBox(height: 20),
            B3Medium(
              text: AppLocalizations.of(context)?.description_of_the_document ??
                  "Description of the document",
            ),
            const SizedBox(height: 8),
            AlphaNumericTextfieldWidget(
              hintText: AppLocalizations.of(context)?.example_description ??
                  'Agreement document that needs eStamping',
              initialText: globalEnvelopeState.envelope.description ?? 'Agreements',
              onTextChanged: (description) {
                viewModel.updateDescription(description);
              },
              hasClearTextButton: true,
              enabled: true,
            ),
            const SizedBox(height: 45),
            B4Bold(
              text: AppLocalizations.of(context)?.documents ?? "Documents",
            ),
            const SizedBox(height: 8),
            ...documents.map((doc) {
              return Column(
                children: [
                  EstampingAccordion(
                    title: doc.title,
                    child: EstampingEnvelopeDetailsDocumentsWidget(
                      document: doc,
                    ),
                  ),
                  const SizedBox(height: 20.0),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
