import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/optional_settings_widgets/optional_form_widget.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_optional_setting/template_optional_setting_footer.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_preview_widgets/template_preview_header.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TemplateOptionalSettingsPage extends ConsumerWidget {
  final bool isFlexiForm;
  final TemplateEntity template;

  const TemplateOptionalSettingsPage({
    super.key,
    required this.isFlexiForm,
    required this.template,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templatePageState = ref.watch(templatePageProvider);
    final templateViewModel = ref.watch(templatePageProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                TemplatePreviewHeader(
                  title: AppLocalizations.of(context)?.optional_settings ??
                      "Optional settings",
                  isEditIcon: false,
                  isBoxShadow: false,
                ),
                const SizedBox(height: 24),
                Expanded(
                    child: OptionalFormWidget(
                  expiryInitialText: templatePageState.envelopeExpiry ?? '',
                  updateExpiry: templateViewModel.setEnvelopeExpiry,
                  watermarkInitialText: templatePageState.watermark ?? '',
                  updateWatermark: templateViewModel.setWatermark,
                  reminderInitialText: templatePageState.reminder ?? '',
                  updateReminder: templateViewModel.setReminder,
                  languageInitialText: templatePageState.language ?? '',
                  updateLanguage: templateViewModel.setLanguage,
                  additionalMessageInitialText:
                      templatePageState.additionalMessage ?? '',
                  updateAdditionalMessage:
                      templateViewModel.setAdditionalMessage,
                  attachments: templatePageState.attachments,
                  pickAndProcessAttachments:
                      templateViewModel.pickAndProcessAttachments,
                  progressMap: templatePageState.progressMap,
                  removeAttachment: templateViewModel.removeAttachment,
                )),
                TemplateOptionalSettingFooter(
                  template: template,
                  isFlexiForm: isFlexiForm,
                ),
              ],
            ),
            if (templatePageState.isLoading) const BackdropLoader(),
          ],
        ),
      ),
    );
  }
}
