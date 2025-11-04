import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/optional_settings_widgets/optional_footer_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/optional_settings_widgets/optional_form_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/optional_settings_widgets/optional_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';

class OptionalSettingsPage extends ConsumerWidget {
  const OptionalSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch connectivity state
    final isConnected = ref.watch(connectivityNotifierProvider);

    // Respond to connectivity changes
    if (!isConnected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(notificationServiceProvider).showOfflineMessage(
          context,
          onRetry: () {
            print('Retrying connection...');
          },
        );
      });
    }

    final previewState = ref.watch(documentPreviewPageProvider);
    final viewModel = ref.watch(documentPreviewPageProvider.notifier);
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        viewModel.resetSigningStatus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  OptionalHeaderWidget(
                      title: AppLocalizations.of(context)?.optional_settings ??
                          'Optional settings'),
                  const SizedBox(height: 24),
                  Expanded(
                    child: OptionalFormWidget(
                      attachments: globalEnvelopeState.envelope.attachments,
                      pickAndProcessAttachments:
                          viewModel.pickAndProcessAttachments,
                      progressMap: globalEnvelopeState.progressMap,
                      removeAttachment: viewModel.removeAttachment,
                      expiryInitialText:
                          globalEnvelopeState.envelope.envelopeExpiry,
                      updateExpiry: viewModel.updateEnvelopeExpiry,
                      watermarkInitialText:
                          globalEnvelopeState.envelope.watermark,
                      updateWatermark: viewModel.updateWatermark,
                      reminderInitialText:
                          globalEnvelopeState.envelope.reminder,
                      updateReminder: viewModel.updateReminders,
                      languageInitialText:
                          globalEnvelopeState.envelope.language,
                      updateLanguage: viewModel.updateLanguage,
                      additionalMessageInitialText:
                          globalEnvelopeState.envelope.additionalMessage,
                      updateAdditionalMessage:
                          viewModel.updateAdditionalMessage,
                    ),
                  ),
                  const OptionalFooterWidget()
                ],
              ),
              if (previewState.isLoading) const BackdropLoader()
            ],
          ),
        ),
      ),
    );
  }
}
