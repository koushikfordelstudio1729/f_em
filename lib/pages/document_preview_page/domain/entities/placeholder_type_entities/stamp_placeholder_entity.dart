import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class ImagePlaceholderEntity {
  final String id;
  final ParticipantEntity assignee;
  final String? base64Data;

  ImagePlaceholderEntity({
    required this.id,
    required this.assignee,
    this.base64Data,
  });
}
