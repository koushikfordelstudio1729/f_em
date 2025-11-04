import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';

class EMDocumentModel {
  final String id;
  final String title;
  final String status;
  final DateTime createdDate;

  EMDocumentModel({
    required this.id,
    required this.title,
    required this.status,
    required this.createdDate,
  });

  // Factory method to create EMDocumentModel from API response (JSON)
  factory EMDocumentModel.fromJson(Map<String, dynamic> json) {
    return EMDocumentModel(
      id: Utils.getValue(json, 'id'),
      title: Utils.getValue(json, 'title'),
      status: Utils.getValue(json, 'status'),
      createdDate: DateTime.parse(Utils.getValue(json, 'createdDate')),
    );
  }

  // Convert Model to an Entity for internal app usage
  EMDocumentEntity toEntity() {
    return EMDocumentEntity(
      documentId: id,
      title: title,
      status: status,
      createdDate: createdDate,
      fileData: '', // Placeholder for file data
    );
  }
}
