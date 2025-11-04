import 'package:em_signer_flutter/commons/utils/utils.dart';

class FileDataModel {
  final String? documentId;
  final String? fileData;
  final String? documentName;
  final bool? isPasswordProtected;

  FileDataModel({
    this.documentId,
    this.fileData,
    this.documentName,
    this.isPasswordProtected,
  });

  FileDataModel copyWith({
    String? documentId,
    String? fileData,
    String? documentName,
    bool? isPasswordProtected,
  }) {
    return FileDataModel(
      documentId: documentId ?? this.documentId,
      fileData: fileData ?? this.fileData,
      documentName: documentName ?? this.documentName,
      isPasswordProtected: isPasswordProtected ?? this.isPasswordProtected,
    );
  }

  @override
  String toString() {
    return 'FileDataModel(documentId: $documentId, fileData: $fileData, documentName: $documentName, isPasswordProtected: $isPasswordProtected)';
  }

  Map<String, dynamic> toJson() {
    return {
      'documentId': documentId,
      'fileData': fileData,
      'documentName': documentName,
      'isPasswordProtected': isPasswordProtected,
    };
  }

  factory FileDataModel.fromJson(Map<String, dynamic> json) {
    return FileDataModel(
      documentId: Utils.getValue<String>(json, 'documentId'),
      fileData: Utils.getValue<String>(json, 'Base64FileData'),
      documentName: Utils.getValue<String>(json, 'DocumentName'),
      isPasswordProtected: Utils.getValue<bool>(json, 'IsPasswordProtected'),
    );
  }
}
