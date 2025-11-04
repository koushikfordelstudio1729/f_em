// lib/commons/entities/document_entity.dart
class DocumentEntity {
  final String id;
  final String title;
  final String initiator;
  final DateTime createdDate;
  final bool needsSignature;
  final bool needsApproval;
  final bool isDraft;

  DocumentEntity({
    required this.id,
    required this.title,
    required this.initiator,
    required this.createdDate,
    required this.needsSignature,
    required this.needsApproval,
    required this.isDraft,
  });
}
