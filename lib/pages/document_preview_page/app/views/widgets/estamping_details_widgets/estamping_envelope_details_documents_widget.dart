import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/e_stamping_articlecodes_entities.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EstampingEnvelopeDetailsDocumentsWidget extends ConsumerWidget {
  final EMDocumentEntity document;

  const EstampingEnvelopeDetailsDocumentsWidget({
    super.key,
    required this.document,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final globalEnvelopeViewModel = ref.watch(globalEnvelopeProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12.0),
        Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextfieldDropdown<ArticleEntity>(
                bottomSheetHeader: AppLocalizations.of(context)?.article_code ??
                    "Article code",
                label: AppLocalizations.of(context)?.article_code ??
                    'Article code',
                hintText: AppLocalizations.of(context)?.select ?? 'Select',
                selectedItem: globalEnvelopeState.estampingArticles.firstWhere(
                  (article) => article.articleCode == document.articleCode,
                  orElse: () => ArticleEntity(articleName: '', articleCode: ''),
                ),
                items: globalEnvelopeState.estampingArticles,
                onItemSelected: (article) {
                  globalEnvelopeViewModel.updateArticleCode(
                      article.articleCode, document);
                },
                getDisplayText: (article) => article.articleName,
                isDisabled: false,
              ),
              const SizedBox(height: 20.0),
              B3Medium(
                text: AppLocalizations.of(context)?.stamp_duty_amount ??
                    "Stamp duty amount",
              ),
              const SizedBox(
                height: 8,
              ),
              NumericTextfieldWidget(
                leadingIconPath: AppIcons.rupeesIcon,
                hintText: AppLocalizations.of(context)?.enter_amount ??
                    'Enter amount',
                initialText: (globalEnvelopeState.envelope.documents ?? [])
                        .firstWhere(
                            (doc) => doc.documentId == document.documentId)
                        .stampDutyAmount ??
                    '',
                onTextChanged: (stampDutyAmount) {
                  globalEnvelopeViewModel.updateStampDutyAmount(
                      stampDutyAmount, document);
                },
                hasClearTextButton: true,
                enabled: true,
              ),
              const SizedBox(height: 20.0),
              B3Medium(
                text: AppLocalizations.of(context)?.consideration_price ??
                    "Consideration price*",
              ),
              const SizedBox(
                height: 8,
              ),
              NumericTextfieldWidget(
                leadingIconPath: AppIcons.rupeesIcon,
                hintText: AppLocalizations.of(context)?.enter_amount ??
                    'Enter amount',
                initialText: (globalEnvelopeState.envelope.documents ?? [])
                        .firstWhere(
                            (doc) => doc.documentId == document.documentId)
                        .considerationPrice ??
                    '',
                onTextChanged: (considerationPrice) {
                  globalEnvelopeViewModel.updateCosiderationAmount(
                      considerationPrice, document);
                },
                hasClearTextButton: true,
                enabled: true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
