import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_preview_widgets/template_preview_footer.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_preview_widgets/template_preview_header.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_preview_widgets/template_preview_pdf.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_preview_widgets/template_subhearder_widget.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TemplatePreviewPage extends ConsumerWidget {
  final TemplateEntity? template;
  final bool isFlexiForm;
  final int? linkworklfowId;

  const TemplatePreviewPage(
      {super.key,
      this.template,
      required this.isFlexiForm,
      this.linkworklfowId = 0});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transformationController = TransformationController();
    final GlobalKey templatePreviewPageKey = GlobalKey();
    final pdfViewerKey = GlobalKey();

    final ValueNotifier<bool> scrollEnabled = ValueNotifier(true);
    int pointerCount = 0;

    void handlePointerDown(PointerDownEvent event) {
      pointerCount++;
      if (pointerCount >= 2) {
        scrollEnabled.value = false;
      }
    }

    void handlePointerUp(PointerUpEvent event) {
      pointerCount = (pointerCount - 1).clamp(0, double.infinity).toInt();
      if (pointerCount < 2) {
        scrollEnabled.value = true;
      }
    }

    final state = ref.watch(templatePageProvider);
    final viewModel = ref.watch(templatePageProvider.notifier);

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (isFlexiForm) {
          ref.read(templatePageProvider.notifier).resetTemplateDetails();
          ref.read(pdfViewerProvider.notifier).reset();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Listener(
            onPointerDown: handlePointerDown,
            onPointerUp: handlePointerUp,
            child: Stack(
              children: [
                Column(
                  children: [
                    TemplatePreviewHeader(
                      title: isFlexiForm
                          ? state.templateInitiationFormState.envelopeName
                          : state.formTemplateFlowState.envelopeName,
                      isEditIcon: !isFlexiForm,
                    ),
                    const TemplateSubhearderWidget(),
                    Expanded(
                      child: InteractiveViewer(
                        transformationController: transformationController,
                        minScale: 0.5,
                        maxScale: 5.0,
                        onInteractionStart: (ScaleStartDetails details) {
                          scrollEnabled.value = false;
                        },
                        onInteractionEnd: (ScaleEndDetails details) {
                          if (pointerCount < 2) {
                            scrollEnabled.value = true;
                          }
                        },
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                          child: KeyedSubtree(
                            key: templatePreviewPageKey,
                            child: TemplatePreviewPdf(
                              key: pdfViewerKey,
                              transformationController:
                                  transformationController,
                              isFlexiForm: isFlexiForm,
                              linkworklfowId: linkworklfowId,
                              template: template,
                              scrollEnabled: scrollEnabled,
                            ),
                          ),
                        ),
                      ),
                    ),
                    //Footer
                    TemplatePreviewFooter(
                      buttonText: viewModel.areAllParticipantsAssigned()
                          ? AppLocalizations.of(context)?.proceed ?? "Proceed"
                          : AppLocalizations.of(context)?.assign_participants ??
                              "Assign participants",
                      template:
                          template ?? TemplateEntity(id: 0, name: '', type: 0),
                      isFlexiForm: isFlexiForm,
                    )
                  ],
                ),
                if (state.isLoading) const BackdropLoader(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
