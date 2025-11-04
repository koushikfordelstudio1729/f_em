import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';

class MergeDocumentEntity {
  final EMDocumentEntity document; // Document to be merged
  final int documentIndex; // Index position of the document
  // final bool
  //     insertBefore; // Determines if the document should be inserted before or after the given index

  MergeDocumentEntity({
    required this.document,
    required this.documentIndex,
    // required this.insertBefore,
  });

  MergeDocumentEntity copyWith({
    EMDocumentEntity? document, // Document to be merged
    int? documentIndex, // Index position of the document
    // bool? insertBefore,
  }) {
    return MergeDocumentEntity(
      document: document ?? this.document,
      documentIndex: documentIndex ?? this.documentIndex,
      // insertBefore: insertBefore ?? this.insertBefore,
    );
  }

  @override
  String toString() {
    return 'MergeDocumentEntity(document: $document, documentIndex: $documentIndex, )';
  }
}
