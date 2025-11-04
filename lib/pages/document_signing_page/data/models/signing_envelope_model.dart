import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_envelope_entity.dart';

class SignatoryModel {
  final int? documentId;
  final int? pfDocumentId;
  final bool? isReviewer;
  final String? emailID;
  final String? name;
  final String? statusID;
  final double? left;
  final double? top;
  final double? width;
  final double? height;
  final String? sinaturePage;
  final String? pageNo;
  final int? subscriberId;
  

  SignatoryModel({
    this.documentId,
    required this.pfDocumentId,
    required this.isReviewer,
    this.emailID,
    this.name,
    this.statusID,
    this.left,
    this.top,
    this.width,
    this.height,
    this.sinaturePage,
    this.pageNo,
    this.subscriberId,
  });

  SignatoryModel copyWith({
    int? documentId,
    int? pfDocumentId,
    bool? isReviewer,
    String? emailID,
    String? name,
    String? statusID,
    double? left,
    double? top,
    double? width,
    double? height,
    String? sinaturePage,
    String? pageNo,
    int? subscriberId,
  }) {
    return SignatoryModel(
      documentId: documentId ?? this.documentId,
      pfDocumentId: pfDocumentId ?? this.pfDocumentId,
      isReviewer: isReviewer ?? this.isReviewer,
      emailID: emailID ?? this.emailID,
      name: name ?? this.name,
      statusID: statusID ?? this.statusID,
      left: left ?? this.left,
      top: top ?? this.top,
      width: width ?? this.width,
      height: height ?? this.height,
      sinaturePage: sinaturePage ?? this.sinaturePage,
      pageNo: pageNo ?? this.pageNo,
      subscriberId: subscriberId ?? this.subscriberId,
    );
  }

  factory SignatoryModel.fromJson(Map<String, dynamic> json, int mergedPages) {
    return SignatoryModel(
      documentId: Utils.getValue<int>(json, 'DocumentId'),
      pfDocumentId: Utils.getValue<int>(json, 'PfDocumentId'),
      isReviewer: Utils.getValue<bool>(json, 'IsReviewer'),
      emailID: Utils.getValue<String>(json, 'EmailID'),
      name: Utils.getValue<String>(json, 'Name'),
      statusID: Utils.getValue<String>(json, 'StatusID'),
      left: Utils.getValue<double>(json, 'Left'),
      top: Utils.getValue<double>(json, 'Top'),
      width: Utils.getValue<double>(json, 'Width'),
      height: Utils.getValue<double>(json, 'Height'),
      sinaturePage: Utils.getValue<String>(json, 'SinaturePage'),
      // pageNo: int.tryParse(
      //     Utils.getValue<String>(json, 'PageNo') ?? '0'), // Convert PageNo
      pageNo: mergedPages != 0 ? (mergedPages + 1).toString() :Utils.getValue<String>(json, 'PageNo') ,
      subscriberId: Utils.getValue<int>(json, 'SubscriberId'),
    );
  }

  @override
  String toString() {
    return 'SignatoryModel(documentId: $documentId, pfDocumentId: $pfDocumentId, isReviewer: $isReviewer, emailID: $emailID, name: $name, statusID: $statusID, left: $left, top: $top, width: $width, height: $height, sinaturePage: $sinaturePage, pageNo: $pageNo, subscriberId: $subscriberId)';
  }
}

class OriginatoryModel {
  final String? emailID;
  final String? name;

  OriginatoryModel({
    this.emailID,
    this.name,
  });

  OriginatoryModel copyWith({
    String? emailID,
    String? name,
  }) {
    return OriginatoryModel(
      emailID: emailID ?? this.emailID,
      name: name ?? this.name,
    );
  }

  factory OriginatoryModel.fromJson(Map<String, dynamic> json) {
    return OriginatoryModel(
      emailID: Utils.getValue<String>(json, 'EmailID'),
      name: Utils.getValue<String>(json, 'Name'),
    );
  }

  @override
  String toString() {
    return 'OriginatoryModel(emailID: $emailID, name: $name)';
  }
}

class SigningEnvelopeModel {
  final List<String>? documentId;
  final String? pfDocumentIds;
  final List<String>? documentName;
  final List<OriginatoryModel>? originatory;
  final List<SignatoryModel>? signatory;
  final int? noOfDocuments;
  final int? noOfAttachments;
  final bool? isPasswordProtected;
  final bool? isSignatory;
  final String? key;
  final String? currentStatus;
  final String? document;
  final bool? isReviewer;
  final List<String>? description;
  final bool? allowDownload;
  final List<String>? linkedWorkflowList;
  final int? mergedPages;

  SigningEnvelopeModel({
    required this.documentId,
    required this.pfDocumentIds,
    required this.documentName,
    required this.originatory,
    required this.signatory,
    required this.noOfDocuments,
    required this.noOfAttachments,
    required this.isPasswordProtected,
    required this.isSignatory,
    required this.key,
    required this.currentStatus,
    required this.document,
    required this.isReviewer,
    required this.description,
    required this.allowDownload,
    required this.linkedWorkflowList,
    required this.mergedPages,
  });

  SigningEnvelopeModel copyWith({
    List<String>? documentId,
    String? pfDocumentIds,
    List<String>? documentName,
    List<OriginatoryModel>? originatory,
    List<SignatoryModel>? signatory,
    int? noOfDocuments,
    int? noOfAttachments,
    bool? isPasswordProtected,
    bool? isSignatory,
    String? key,
    String? currentStatus,
    String? document,
    bool? isReviewer,
    List<String>? description,
    bool? allowDownload,
    List<String>? linkedWorkflowList,
    int? mergedPages,
  }) {
    return SigningEnvelopeModel(
      documentId: documentId ?? this.documentId,
      pfDocumentIds: pfDocumentIds ?? this.pfDocumentIds,
      documentName: documentName ?? this.documentName,
      originatory: originatory ?? this.originatory,
      signatory: signatory ?? this.signatory,
      noOfDocuments: noOfDocuments ?? this.noOfDocuments,
      noOfAttachments: noOfAttachments ?? this.noOfAttachments,
      isPasswordProtected: isPasswordProtected ?? this.isPasswordProtected,
      isSignatory: isSignatory ?? this.isSignatory,
      key: key ?? this.key,
      currentStatus: currentStatus ?? this.currentStatus,
      document: document ?? this.document,
      isReviewer: isReviewer ?? this.isReviewer,
      description: description ?? this.description,
      allowDownload: allowDownload ?? this.allowDownload,
      linkedWorkflowList: linkedWorkflowList ?? this.linkedWorkflowList,
      mergedPages: mergedPages ?? this.mergedPages,
    );
  }

  factory SigningEnvelopeModel.fromJson(Map<String, dynamic> json) {
    final originatoryJson = Utils.getValue<dynamic>(json, 'Originatory');
    final mergedPages = Utils.getValue<int>(json, 'MergedPages');
    CentralizedLocalStorageService _storageService = CentralizedLocalStorageService();
    _storageService.saveData('MergedPages', mergedPages.toString());
    
    
    final originatoryList = (originatoryJson is List)
        ? originatoryJson
            .map((item) => OriginatoryModel.fromJson(item))
            .toList()
        : (originatoryJson != null
            ? [OriginatoryModel.fromJson(originatoryJson)]
            : <OriginatoryModel>[]);

    final signatoryJson = Utils.getValue<List<dynamic>>(json, 'Signatory');
    
    final signatoryList = signatoryJson != null
      ? signatoryJson
          .map(
              (item) => SignatoryModel.fromJson(item as Map<String, dynamic>, mergedPages!))
          .toList()
      : <SignatoryModel>[];

    // Handle CurrentStatus explicitly
    final currentStatus = json['CurrentStatus'];
    final String? currentStatusString = currentStatus is Map
        ? currentStatus.toString()
        : (currentStatus?.toString());

    return SigningEnvelopeModel(
      documentId: (Utils.getValue<List<dynamic>>(json, 'DocumentId') ?? [])
          .map((e) => e.toString())
          .toList(),
      pfDocumentIds: Utils.getValue<String>(json, 'PfDocumentIds'),
      documentName: (Utils.getValue<List<dynamic>>(json, 'DocumentName') ?? [])
          .map((e) => e.toString())
          .toList(),
      originatory: originatoryList,
      signatory: signatoryList,
      noOfAttachments: Utils.getValue<int>(json, 'NoOfAttachments'),
      noOfDocuments: Utils.getValue<int>(json, 'NoOfDocuments'),
      isPasswordProtected: Utils.getValue<bool>(json, 'IsPasswordProtected'),
      isSignatory: Utils.getValue<bool>(json, 'IsSignatory'),
      key: Utils.getValue<String>(json, 'Key'),
      currentStatus: currentStatusString, // Use the properly handled status
      document: Utils.getValue<String>(json, 'Document'),
      isReviewer: Utils.getValue<bool>(json, 'IsReviewer'),
      description: (Utils.getValue<List<dynamic>>(json, 'Description') ?? [])
          .map((e) => e.toString())
          .toList(),
      allowDownload: Utils.getValue<bool>(json, 'AllowDownload'),
      
      linkedWorkflowList:
          (Utils.getValue<List<dynamic>>(json, 'LinkedWorkflowList') ?? [])
              .map((e) => e.toString())
              .toList(),
      mergedPages: Utils.getValue<int>(json, 'MergedPages'),
    );
  }

  // to entity method
  SigningEnvelopeEntity toEntity() {
    return SigningEnvelopeEntity(
      base64EnvelopeDocument: document,
      originatoryName: (originatory != [] && originatory != null)
          ? originatory?.first.name
          : '',
      originatorEmail: (originatory != [] && originatory != null)
          ? originatory?.first.emailID
          : '',
      envelopeName: documentName?.first ?? '',
      numberOfDocuments: documentId?.length ?? 0,
      signatories: signatory ?? [],
      mergedPages: mergedPages ?? 0,
      pfDocumentIds: pfDocumentIds
              ?.split(',')
              .map((id) => int.parse(id.trim()))
              .toList() ??
          [],
    );
  }

  @override
  String toString() {
    return 'SigningEnvelopeModel(documentId: $documentId, pfDocumentIds: $pfDocumentIds, documentName: $documentName, originatory: $originatory, signatory: $signatory, noOfDocuments: $noOfDocuments, noOfAttachments: $noOfAttachments, isPasswordProtected: $isPasswordProtected, isSignatory: $isSignatory, key: $key, currentStatus: $currentStatus, document: $document, isReviewer: $isReviewer, description: $description, allowDownload: $allowDownload, linkedWorkflowList: $linkedWorkflowList, mergedPages: $mergedPages)';
  }
}
