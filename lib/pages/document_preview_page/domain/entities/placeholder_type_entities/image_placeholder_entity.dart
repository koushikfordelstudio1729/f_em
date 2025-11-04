import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class ImagePlaceholderEntity {
  final String id;
  final ParticipantEntity assignee;
  final int selectedPage;
  final int positionLeft;
  final int positionTop;

  ImagePlaceholderEntity({
    required this.id,
    required this.assignee,
    required this.selectedPage,
    required this.positionLeft,
    required this.positionTop,
  });
}
