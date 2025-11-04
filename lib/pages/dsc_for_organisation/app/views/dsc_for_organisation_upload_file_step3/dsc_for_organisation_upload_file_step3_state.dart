import 'package:em_signer_flutter/commons/components/envelope/domain/entities/uploaded_document_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';

class DscForOrganisationUploadFileStep3State {
  final bool isLoading;
  final int currentStep;
  final int totalSteps;
  final List<EMDocumentEntity> documents;
  final Map<String, double> progressMap;
  final List<UploadedDocumentEntity> uploadedDocuments;
  final EMDocumentEntity? signatoryPhoto;
  final EMDocumentEntity? signatoryProof;
  final String signatoryProofType;
  final EMDocumentEntity? idProof;
  final String idProofType;
  final EMDocumentEntity? hsmDeclaration;
  final EMDocumentEntity? bankStatement;
  final String hsmDeclarationType;
  final bool isUploadingSignatoryPhoto;
  final bool isUploadingSignatoryProof;
  final bool isUploadingIdProof;
  final bool isUploadingHsmDeclaration;
  final bool isUploadingBankStatement;
  final EMDocumentEntity? pan;
  final bool isUploadingPan;
  final EMDocumentEntity? incorporationCertificate;
  final bool isUploadingIncorporationCertificate;
  final bool fileSizeLimitExceeded;

  const DscForOrganisationUploadFileStep3State({
    this.currentStep = 1,
    this.totalSteps = 3,
    this.isLoading = false,
    this.documents = const [],
    this.progressMap = const {},
    this.uploadedDocuments = const [],
    this.signatoryPhoto,
    this.signatoryProof,
    this.signatoryProofType = "",
    this.idProof,
    this.idProofType = "",
    this.hsmDeclaration,
    this.hsmDeclarationType = "",
    this.isUploadingSignatoryPhoto = false,
    this.isUploadingSignatoryProof = false,
    this.isUploadingIdProof = false,
    this.isUploadingHsmDeclaration = false,
    this.fileSizeLimitExceeded = false,
    this.bankStatement,
    this.isUploadingBankStatement = false,
    this.pan,
    this.isUploadingPan = false,
    this.incorporationCertificate,
    this.isUploadingIncorporationCertificate = false,
  });

  factory DscForOrganisationUploadFileStep3State.initial() {
    return const DscForOrganisationUploadFileStep3State(
      currentStep: 1,
      totalSteps: 3,
      isLoading: false,
      documents: [],
      progressMap: {},
      uploadedDocuments: [],
      signatoryPhoto: null,
      signatoryProof: null,
      signatoryProofType: "",
      idProof: null,
      idProofType: "",
      hsmDeclaration: null,
      hsmDeclarationType: "",
      isUploadingSignatoryPhoto: false,
      isUploadingSignatoryProof: false,
      isUploadingIdProof: false,
      isUploadingHsmDeclaration: false,
      fileSizeLimitExceeded: false,
      bankStatement: null,
      isUploadingBankStatement: false,
      pan: null,
      isUploadingPan: false,
      incorporationCertificate: null,
      isUploadingIncorporationCertificate: false,
    );
  }

  DscForOrganisationUploadFileStep3State copyWith({
    int? currentStep,
    int? totalSteps,
    TemplateEntity? currentTemplate,
    bool? isLoading,
    List<EMDocumentEntity>? documents,
    Map<String, double>? progressMap,
    List<UploadedDocumentEntity>? uploadedDocuments,
    EMDocumentEntity? signatoryPhoto,
    EMDocumentEntity? signatoryProof,
    String? signatoryProofType,
    EMDocumentEntity? idProof,
    String? idProofType,
    EMDocumentEntity? hsmDeclaration,
    String? hsmDeclarationType,
    bool? isUploadingSignatoryPhoto,
    bool? isUploadingSignatoryProof,
    bool? isUploadingIdProof,
    bool? isUploadingHsmDeclaration,
    bool clearSignatoryPhoto = false,
    bool clearSignatoryProof = false,
    bool clearIdProof = false,
    bool clearHsmDeclaration = false,
    bool? fileSizeLimitExceeded,
    EMDocumentEntity? bankStatement,
    bool? isUploadingBankStatement,
    bool? clearBankStatement,
    EMDocumentEntity? pan,
    bool? isUploadingPan,
    bool? clearPan,
    EMDocumentEntity? incorporationCertificate,
    bool? isUploadingIncorporationCertificate,
    bool? clearIncorporationCertificate,
  }) {
    return DscForOrganisationUploadFileStep3State(
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps ?? this.totalSteps,
      isLoading: isLoading ?? this.isLoading,
      documents: documents ?? this.documents,
      progressMap: progressMap ?? this.progressMap,
      uploadedDocuments: uploadedDocuments ?? this.uploadedDocuments,
      signatoryPhoto:
          clearSignatoryPhoto ? null : (signatoryPhoto ?? this.signatoryPhoto),
      signatoryProof:
          clearSignatoryProof ? null : (signatoryProof ?? this.signatoryProof),
      signatoryProofType: signatoryProofType ?? this.signatoryProofType,
      idProof: clearIdProof ? null : (idProof ?? this.idProof),
      idProofType: idProofType ?? this.idProofType,
      hsmDeclaration:
          clearHsmDeclaration ? null : (hsmDeclaration ?? this.hsmDeclaration),
      hsmDeclarationType: hsmDeclarationType ?? this.hsmDeclarationType,
      isUploadingSignatoryPhoto:
          isUploadingSignatoryPhoto ?? this.isUploadingSignatoryPhoto,
      isUploadingSignatoryProof:
          isUploadingSignatoryProof ?? this.isUploadingSignatoryProof,
      isUploadingIdProof: isUploadingIdProof ?? this.isUploadingIdProof,
      isUploadingHsmDeclaration:
          isUploadingHsmDeclaration ?? this.isUploadingHsmDeclaration,
      fileSizeLimitExceeded:
          fileSizeLimitExceeded ?? this.fileSizeLimitExceeded,
      bankStatement: (clearBankStatement ?? false)
          ? null
          : (bankStatement ?? this.bankStatement),
      isUploadingBankStatement:
          isUploadingBankStatement ?? this.isUploadingBankStatement,
      pan: (clearPan ?? false) ? null : (pan ?? this.pan),
      isUploadingPan: isUploadingPan ?? this.isUploadingPan,
      incorporationCertificate: (clearIncorporationCertificate ?? false)
          ? null
          : (incorporationCertificate ?? this.incorporationCertificate),
      isUploadingIncorporationCertificate:
          isUploadingIncorporationCertificate ??
              this.isUploadingIncorporationCertificate,
    );
  }
}
