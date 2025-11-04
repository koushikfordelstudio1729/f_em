import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReviewInitiationFormBottomsheet extends ConsumerStatefulWidget {
  final String initialText;

  const ReviewInitiationFormBottomsheet({
    super.key,
    this.initialText = '',
  });

  @override
  ConsumerState<ReviewInitiationFormBottomsheet> createState() =>
      _ReviewInitiationFormBottomsheetState();
}

class _ReviewInitiationFormBottomsheetState
    extends ConsumerState<ReviewInitiationFormBottomsheet> {
  late TextEditingController _textController;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.initialText);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleReset() {
    _textController.clear(); // Clear the text field
  }

  @override
  Widget build(BuildContext context) {
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final globalEnvelopeViewmodel = ref.read(globalEnvelopeProvider.notifier);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              H2Medium(
                  text: AppLocalizations.of(context)?.review_remarks ??
                      'Review remarks'),
              const SizedBox(height: 16),
              TextFormField(
                controller: _textController,
                focusNode: _focusNode,
                style: TextStyles.b3Medium(),
                maxLines: 4,
                enabled: true,
                readOnly: false,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.transparent,
                  isCollapsed: true,
                  contentPadding: const EdgeInsetsDirectional.symmetric(
                    vertical: 12.0,
                    horizontal: 16.0,
                  ),
                  hintText: AppLocalizations.of(context)?.enter_review_here ??
                      'Enter review here',
                  hintStyle: TextStyles.b3Medium(
                    color: AppColors.brandNeutral400,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: const BorderSide(
                      color: AppColors.brandNeutral200,
                      width: 1.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: const BorderSide(
                      color: AppColors.brandNeutral200,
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
                onChanged: (value) {
                  globalEnvelopeViewmodel.updateReview(value);
                },
              ),
            ],
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: globalEnvelopeState.reviewerComment != null &&
                          globalEnvelopeState.reviewerComment!.isEmpty
                      ? AppLocalizations.of(context)?.cancel ?? 'Cancel'
                      : AppLocalizations.of(context)?.reset ?? 'Reset',
                  labelColor: globalEnvelopeState.reviewerComment != null &&
                          globalEnvelopeState.reviewerComment!.isEmpty
                      ? AppColors.brandNeutral900
                      : AppColors.brandNeutral500,
                  borderColor: globalEnvelopeState.reviewerComment != null &&
                          globalEnvelopeState.reviewerComment!.isEmpty
                      ? AppColors.brandNeutral600
                      : AppColors.brandNeutral200,
                  onPressed: globalEnvelopeState.reviewerComment != null &&
                          globalEnvelopeState.reviewerComment!.isNotEmpty
                      ? () {
                          globalEnvelopeViewmodel.clearReview();
                          _handleReset();
                        }
                      : () {
                          Navigator.pop(context);
                        },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SolidButtonWidget(
                  label: AppLocalizations.of(context)?.submit ?? 'Submit',
                  onPressed: globalEnvelopeState.reviewerComment != null &&
                          globalEnvelopeState.reviewerComment!.isNotEmpty
                      ? () {
                          ref
                              .read(documentPreviewPageProvider.notifier)
                              .updateSignatureStatus(SigningStatus.signed);
                          Navigator.pop(context);
                          ref
                              .read(documentPreviewPageProvider.notifier)
                              .handlePreviewProceedClick(context, ref);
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
