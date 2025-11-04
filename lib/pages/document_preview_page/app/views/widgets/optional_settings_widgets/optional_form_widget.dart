import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_constants.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/optional_settings_widgets/optional_attachment.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OptionalFormWidget extends ConsumerWidget {
  const OptionalFormWidget({
    super.key,
    this.expiryInitialText,
    required this.updateExpiry,
    this.watermarkInitialText,
    required this.updateWatermark,
    this.reminderInitialText,
    required this.updateReminder,
    this.languageInitialText,
    required this.updateLanguage,
    this.additionalMessageInitialText,
    required this.updateAdditionalMessage,
    required this.attachments,
    required this.pickAndProcessAttachments,
    required this.progressMap,
    required this.removeAttachment,
  });

  final String? expiryInitialText;
  final Function(String) updateExpiry;
  final String? watermarkInitialText;
  final Function(String) updateWatermark;
  final String? reminderInitialText;
  final Function(String) updateReminder;
  final String? languageInitialText;
  final Function(String) updateLanguage;
  final String? additionalMessageInitialText;
  final Function(String) updateAdditionalMessage;
  final List<EMDocumentEntity> attachments;
  final Function(BuildContext) pickAndProcessAttachments;
  final Map<String, double> progressMap;
  final Function(EMDocumentEntity) removeAttachment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Medium(
              text: AppLocalizations.of(context)?.envelope_expiry_days ??
                  "Envelope expiry (in days)",
            ),
            const SizedBox(
              height: 8,
            ),
            NumericTextfieldWidget(
              hintText:
                  AppLocalizations.of(context)?.example_expiry ?? 'e.g. 4',
              initialText: expiryInitialText ?? '',
              onTextChanged: updateExpiry,
              hasClearTextButton: true,
              enabled: true,
            ),
            const SizedBox(
              height: 12,
            ),
            B3Medium(
              text: AppLocalizations.of(context)?.watermark ?? "Watermark",
            ),
            const SizedBox(
              height: 8,
            ),
            AlphaNumericTextfieldWidget(
              hintText: '',
              initialText: watermarkInitialText ?? '',
              onTextChanged: updateWatermark,
            ),
            const SizedBox(
              height: 12,
            ),
            TextfieldDropdown<String>(
              label: AppLocalizations.of(context)?.reminder ?? 'Reminder',
              hintText: '',
              items: [
                AppLocalizations.of(context)?.dont_remind ?? 'Don’t remind',
                AppLocalizations.of(context)?.every_day ?? 'Every day',
                AppLocalizations.of(context)?.every_3_days ?? 'Every 3 day',
                AppLocalizations.of(context)?.every_5_days ?? 'Every 5 day',
                AppLocalizations.of(context)?.every_7_days ?? 'Every 7 day',
              ],
              selectedItem: reminderInitialText ??
                  AppLocalizations.of(context)?.dont_remind ??
                  'Don’t remind',
              onItemSelected: updateReminder,
              getDisplayText: (reminder) => reminder,
              isDisabled: false,
            ),
            const SizedBox(
              height: 20,
            ),
            TextfieldDropdown<String>(
              label: AppLocalizations.of(context)?.workflow_language ??
                  'Workflow language',
              hintText: '',
              // selectedItem: _globalEnvelopeState.envelope.language ?? 'English',
              items: AppConstants.supportedLanguages
                  .map((lang) => lang.name)
                  .toList(),
              selectedItem: languageInitialText ??
                  AppLocalizations.of(context)?.english ??
                  'English',
              onItemSelected: updateLanguage,
              getDisplayText: (language) => language,
              isDisabled: false,
            ),
            const SizedBox(
              height: 20,
            ),
            OptionalAttachment(
              attachments: attachments,
              pickAndProcessAttachments: pickAndProcessAttachments,
              progressMap: progressMap,
              removeAttachment: removeAttachment,
            ),
            // const Attachment(),
            const SizedBox(
              height: 20,
            ),
            B3Medium(
              text: AppLocalizations.of(context)?.additional_message ??
                  "Additional message",
            ),
            const SizedBox(
              height: 8,
            ),
            TextFormField(
              initialValue: additionalMessageInitialText ?? '',
              maxLines: 5,
              style: TextStyles.b3Medium(),
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                      const BorderSide(color: AppColors.brandNeutral200),
                ),
              ),
              inputFormatters: [
                LengthLimitingTextInputFormatter(200),
                FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                // This prevents typing a space as the first character
                TextInputFormatter.withFunction((oldValue, newValue) {
                  // If the field was empty and new value starts with space, reject it
                  if (oldValue.text.isEmpty && newValue.text.startsWith(' ')) {
                    return oldValue;
                  }
                  // If we're editing in the middle and adding text that would create a leading space, reject it
                  if (newValue.text.startsWith(' ')) {
                    return oldValue;
                  }
                  // Otherwise accept the new value
                  return newValue;
                }),
              ],
              onChanged: updateAdditionalMessage,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
