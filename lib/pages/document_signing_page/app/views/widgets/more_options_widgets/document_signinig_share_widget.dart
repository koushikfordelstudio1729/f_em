import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'widgets/reason_field.dart';

class ShareFieldWidget extends ConsumerStatefulWidget {
  const ShareFieldWidget({super.key});

  @override
  ConsumerState<ShareFieldWidget> createState() => _ShareFieldWidgetState();
}

class _ShareFieldWidgetState extends ConsumerState<ShareFieldWidget> {
  static const int maxCharacters = 200;
  bool isShareAttachmentsChecked = false;
  String email = '';
  String message = '';
  String oldMessage = '';
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.read(documentSigningPageProvider.notifier);

    return Material(
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: ListView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                children: [
                  H3Medium(
                      text: AppLocalizations.of(context)?.share ?? 'Share'),
                  const SizedBox(height: 20),

                  B3Medium(
                      text:
                          AppLocalizations.of(context)?.email_id ?? 'Email ID'),
                  const SizedBox(height: 4),
                  EmailTextFieldWidget(
                    onTextChanged: (value) {
                      email = value;
                    },
                  ),
                  const SizedBox(height: 20),

                  // Reason field with character limit
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ReasonField(
                        hintText: AppLocalizations.of(context)
                                ?.specify_the_reason_for_delegating_the_envelope ??
                            "Specify the reason for delegating the envelope",
                        title:
                            AppLocalizations.of(context)?.message ?? 'Message',
                        isMaximumLimit: true,
                        isOptional: true,
                        onChanged: (value) {
                          if (value.length <= maxCharacters) {
                            setState(() {
                              message = value;
                              oldMessage = message;
                            });
                          } else {
                            setState(() {
                              message = oldMessage;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),

                  // Share Attachments Checkbox
                  CustomCheckbox(
                    onTap: () {
                      setState(() {
                        isShareAttachmentsChecked = !isShareAttachmentsChecked;
                      });
                    },
                    isChecked: isShareAttachmentsChecked,
                    text: 'Share attachments',
                    size: 24,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.maxFinite,
                child: SolidButtonWidget(
                  label: AppLocalizations.of(context)?.share ?? 'Share',
                  onPressed: () {
                    viewModel.shareWorkflow(
                      context,
                      email,
                      message,
                      isShareAttachmentsChecked,
                    );
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
