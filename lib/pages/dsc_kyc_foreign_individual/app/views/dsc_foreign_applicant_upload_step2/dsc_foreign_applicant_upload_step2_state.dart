import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';

class DscForeignApplicantUploadStep2State {
  final String idProofType;
  final String addressProofType;

  final EMDocumentEntity? applicantPhoto;
  final bool isUploadingApplicantPhoto;

  final EMDocumentEntity? idProof;
  final bool isUploadingIdProof;

  final EMDocumentEntity? addressProof;
  final bool isUploadingAddressProof;

  final Map<String, double> progressMap;
  final bool fileSizeLimitExceeded;

  final bool isSubmitting;
  final String? submissionError;

  const DscForeignApplicantUploadStep2State({
    this.idProofType = '',
    this.addressProofType = '',
    this.applicantPhoto,
    this.isUploadingApplicantPhoto = false,
    this.idProof,
    this.isUploadingIdProof = false,
    this.addressProof,
    this.isUploadingAddressProof = false,
    this.progressMap = const {},
    this.fileSizeLimitExceeded = false,
    this.isSubmitting = false,
    this.submissionError,
  });

  DscForeignApplicantUploadStep2State copyWith({
    String? idProofType,
    String? addressProofType,
    EMDocumentEntity? applicantPhoto,
    bool? isUploadingApplicantPhoto,
    EMDocumentEntity? idProof,
    bool? isUploadingIdProof,
    EMDocumentEntity? addressProof,
    bool? isUploadingAddressProof,
    Map<String, double>? progressMap,
    bool? fileSizeLimitExceeded,
    bool? clearApplicantPhoto = false,
    bool? clearIdProof = false,
    bool? clearAddressProof = false, 
    String? submissionError, 
    bool? isSubmitting,
  }) {
    return DscForeignApplicantUploadStep2State(
      idProofType: idProofType ?? this.idProofType,
      addressProofType: addressProofType ?? this.addressProofType,
      applicantPhoto:
          (clearApplicantPhoto ?? false) ? null : (applicantPhoto ?? this.applicantPhoto),
      isUploadingApplicantPhoto:
          isUploadingApplicantPhoto ?? this.isUploadingApplicantPhoto,
      idProof: (clearIdProof ?? false) ? null : (idProof ?? this.idProof),
      isUploadingIdProof: isUploadingIdProof ?? this.isUploadingIdProof,
      addressProof:
          (clearAddressProof ?? false) ? null : (addressProof ?? this.addressProof),
      isUploadingAddressProof:
          isUploadingAddressProof ?? this.isUploadingAddressProof,
      progressMap: progressMap ?? this.progressMap,
      fileSizeLimitExceeded:
          fileSizeLimitExceeded ?? this.fileSizeLimitExceeded,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      submissionError: submissionError ?? this.submissionError,
    );
  }
}
