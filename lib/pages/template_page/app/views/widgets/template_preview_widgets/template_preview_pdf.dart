import 'package:em_signer_flutter/commons/components/pdf_viewer/app/views/pdf_viewer_from_base64_new.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TemplatePreviewPdf extends ConsumerStatefulWidget {
  final TransformationController transformationController;
  final bool isFlexiForm;
  final int? linkworklfowId;
  final TemplateEntity? template;
  final ValueNotifier<bool> scrollEnabled;

  const TemplatePreviewPdf({
    super.key,
    required this.transformationController,
    required this.isFlexiForm,
    this.linkworklfowId = 0,
    this.template,
    required this.scrollEnabled,
  });

  @override
  ConsumerState<TemplatePreviewPdf> createState() => _TemplatePreviewPdfState();
}

class _TemplatePreviewPdfState extends ConsumerState<TemplatePreviewPdf> {
  // Create a stable key for the PDF viewer
  final _pdfViewerKey = GlobalKey();

  List<String>? _currentBase64Strings;

  @override
  Widget build(BuildContext context) {
    final templateState = ref.watch(templatePageProvider);
    final templatePageViewModel = ref.read(templatePageProvider.notifier);

    final List<String> base64Strings = widget.isFlexiForm
        ? templateState.templateDetails
            .map((doc) => doc.base64FileData ?? '')
            .toList()
        : templateState.formTemplateFlowState.documents
            .map((doc) => doc.fileData)
            .toList();

    final bool base64StringsChanged = _currentBase64Strings == null ||
        _currentBase64Strings!.length != base64Strings.length ||
        _currentBase64Strings!
            .asMap()
            .entries
            .any((entry) => entry.value != base64Strings[entry.key]);

    if (base64StringsChanged) {
      _currentBase64Strings = List.from(base64Strings);
    }

    final Key viewerKey = base64StringsChanged
        ? ValueKey('pdf_viewer_${base64Strings.hashCode}')
        : _pdfViewerKey;

    return PdfViewerFromBase64New(
      key: viewerKey,
      base64Strings: base64Strings,
      draggableWidgets: templatePageViewModel.buildTemplateControls(
        transformationController: widget.transformationController,
        scrollEnabled: widget.scrollEnabled,
        ref: ref,
        template: widget.template,
      ),
      onBackgroundTap: () {},
      scrollEnabled: widget.scrollEnabled,
      onPageSizesAvailable: (containerWidth, pdfPages) {
        templatePageViewModel.rescaleControlsToActualSize(
          containerWidth,
          pdfPages,
        );
      },
    );
  }
}
