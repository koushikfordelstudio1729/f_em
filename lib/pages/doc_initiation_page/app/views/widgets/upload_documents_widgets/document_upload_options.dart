import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/upload_documents_widgets/document_upload_option_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DocumentUploadOptions extends ConsumerWidget {
  final BuildContext parentContext;

  const DocumentUploadOptions({
    super.key,
    required this.parentContext,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewmodel = ref.watch(docInitiationPageProvider.notifier);

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        vertical: 12,
        horizontal: 16,
      ),
      child: Column(
        children: [
          DocumentUploadOptionItem(
            title: AppLocalizations.of(context)?.upload_from_gallery ?? 'Upload from gallery',
            iconPath: AppIcons.photoAlbumIcon,
            onTap: () {
              Navigator.of(context).pop();
              viewmodel.pickAndProcessImages(parentContext);
            },
          ),
          const SizedBox(height: 12),
          DocumentUploadOptionItem(
            title: AppLocalizations.of(context)?.upload_document ??
                'Upload document',
            iconPath: AppIcons.pdfIcon,
            onTap: () {
              Navigator.of(context).pop();
              viewmodel.pickAndProcessDocuments(parentContext);
            },
          ),
        ],
      ),
    );
  }
}
