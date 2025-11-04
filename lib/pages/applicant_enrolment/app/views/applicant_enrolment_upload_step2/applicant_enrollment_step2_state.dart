// applicant_enrolment_step2_state.dart
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';

class ApplicantEnrolmentStep2State {
  // Document Upload
  final String? applicantPhotoPath;
  final String? panProofPath;
  final String? idProofType;
  final String? idProofPath;

  // Upload states
  final bool isUploadingPhoto;
  final bool isUploadingPanProof;
  final bool isUploadingIdProof;

  // Document entities
  final EMDocumentEntity? applicantPhotoDocument;
  final EMDocumentEntity? panProofDocument;
  final EMDocumentEntity? idProofDocument;

  // Progress tracking
  final Map<String, double> progressMap;

  // Clear flags for proper state management
  final bool clearApplicantPhoto;
  final bool clearPanProof;
  final bool clearIdProof;

  // File size validation
  final bool fileSizeLimitExceeded;

  // Validation
  final bool isStep2Valid;

  const ApplicantEnrolmentStep2State({
    this.applicantPhotoPath,
    this.panProofPath,
    this.idProofType,
    this.idProofPath,
    this.isUploadingPhoto = false,
    this.isUploadingPanProof = false,
    this.isUploadingIdProof = false,
    this.applicantPhotoDocument,
    this.panProofDocument,
    this.idProofDocument,
    this.progressMap = const {},
    this.clearApplicantPhoto = false,
    this.clearPanProof = false,
    this.clearIdProof = false,
    this.fileSizeLimitExceeded = false,
    this.isStep2Valid = false,
  });

  ApplicantEnrolmentStep2State copyWith({
    String? applicantPhotoPath,
    String? panProofPath,
    String? idProofType,
    String? idProofPath,
    bool? isUploadingPhoto,
    bool? isUploadingPanProof,
    bool? isUploadingIdProof,
    EMDocumentEntity? applicantPhotoDocument,
    EMDocumentEntity? panProofDocument,
    EMDocumentEntity? idProofDocument,
    Map<String, double>? progressMap,
    bool? clearApplicantPhoto,
    bool? clearPanProof,
    bool? clearIdProof,
    bool? fileSizeLimitExceeded,
    bool? isStep2Valid,
  }) {
    return ApplicantEnrolmentStep2State(
      applicantPhotoPath: clearApplicantPhoto == true
          ? null
          : (applicantPhotoPath ?? this.applicantPhotoPath),
      panProofPath:
          clearPanProof == true ? null : (panProofPath ?? this.panProofPath),
      idProofType: idProofType ?? this.idProofType,
      idProofPath:
          clearIdProof == true ? null : (idProofPath ?? this.idProofPath),
      isUploadingPhoto: isUploadingPhoto ?? this.isUploadingPhoto,
      isUploadingPanProof: isUploadingPanProof ?? this.isUploadingPanProof,
      isUploadingIdProof: isUploadingIdProof ?? this.isUploadingIdProof,
      applicantPhotoDocument: clearApplicantPhoto == true
          ? null
          : (applicantPhotoDocument ?? this.applicantPhotoDocument),
      panProofDocument: clearPanProof == true
          ? null
          : (panProofDocument ?? this.panProofDocument),
      idProofDocument: clearIdProof == true
          ? null
          : (idProofDocument ?? this.idProofDocument),
      progressMap: progressMap ?? this.progressMap,
      clearApplicantPhoto: false, // Reset clear flags
      clearPanProof: false,
      clearIdProof: false,
      fileSizeLimitExceeded:
          fileSizeLimitExceeded ?? this.fileSizeLimitExceeded,
      isStep2Valid: isStep2Valid ?? this.isStep2Valid,
    );
  }
}
