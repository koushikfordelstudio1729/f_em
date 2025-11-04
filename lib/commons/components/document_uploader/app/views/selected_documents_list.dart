import 'package:em_signer_flutter/commons/components/document_uploader/app/views/selected_documents_list_item.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:flutter/material.dart';

class SelectedDocumentsList extends StatelessWidget {
  final List<EMDocumentEntity> documents;
  final Map<String, double> progressMap;
  final Function(EMDocumentEntity) onRemoveDocument;

  const SelectedDocumentsList({
    super.key,
    required this.documents,
    required this.progressMap,
    required this.onRemoveDocument,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...documents.map((document) {
          // Get progress for each document, default to 0 if not available
          double progress = progressMap[document.documentId] ?? 0.0;
          return Column(
            children: [
              SelectedDocumentListItem(
                file: document,
                progress: progress, // Pass the progress to the item
                // ref: ref,
                onRemoveDocument: onRemoveDocument,
              ),
              const SizedBox(height: 12),
            ],
          );
        }),
      ],
    );
  }
}
