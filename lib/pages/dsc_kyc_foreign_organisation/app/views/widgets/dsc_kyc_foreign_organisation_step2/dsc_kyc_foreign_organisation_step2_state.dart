import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
class DscKycForeignOrganisationStep2State {
  final EMDocumentEntity? applicantPhoto;
  final EMDocumentEntity? organisationIdProof;
  final EMDocumentEntity? organisationAddressProof;
  final EMDocumentEntity? authorisationLetter;
  final EMDocumentEntity? registrationDocument;

  final bool isUploadingApplicantPhoto;
  final bool isUploadingOrganisationIdProof;
  final bool isUploadingOrganisationAddressProof;
  final bool isUploadingAuthorisationLetter;
  final bool isUploadingRegistrationDocument;

  final Map<String, double> progressMap;

  DscKycForeignOrganisationStep2State({
    required this.applicantPhoto,
    required this.organisationIdProof,
    required this.organisationAddressProof,
    required this.authorisationLetter,
    required this.registrationDocument,
    required this.isUploadingApplicantPhoto,
    required this.isUploadingOrganisationIdProof,
    required this.isUploadingOrganisationAddressProof,
    required this.isUploadingAuthorisationLetter,
    required this.isUploadingRegistrationDocument,
    required this.progressMap,
  });

  bool get allDocumentsUploaded =>
      applicantPhoto != null &&
      organisationIdProof != null &&
      organisationAddressProof != null &&
      authorisationLetter != null &&
      registrationDocument != null;

  factory DscKycForeignOrganisationStep2State.initial() {
    return DscKycForeignOrganisationStep2State(
      applicantPhoto: null,
      organisationIdProof: null,
      organisationAddressProof: null,
      authorisationLetter: null,
      registrationDocument: null,
      isUploadingApplicantPhoto: false,
      isUploadingOrganisationIdProof: false,
      isUploadingOrganisationAddressProof: false,
      isUploadingAuthorisationLetter: false,
      isUploadingRegistrationDocument: false,
      progressMap: {},
    );
  }

  DscKycForeignOrganisationStep2State copyWith({
    EMDocumentEntity? applicantPhoto,
    EMDocumentEntity? organisationIdProof,
    EMDocumentEntity? organisationAddressProof,
    EMDocumentEntity? authorisationLetter,
    EMDocumentEntity? registrationDocument,
    bool? isUploadingApplicantPhoto,
    bool? isUploadingOrganisationIdProof,
    bool? isUploadingOrganisationAddressProof,
    bool? isUploadingAuthorisationLetter,
    bool? isUploadingRegistrationDocument,
    Map<String, double>? progressMap,
    // Add explicit flags for setting documents to null
    bool clearApplicantPhoto = false,
    bool clearOrganisationIdProof = false,
    bool clearOrganisationAddressProof = false,
    bool clearAuthorisationLetter = false,
    bool clearRegistrationDocument = false,
  }) {
    return DscKycForeignOrganisationStep2State(
      applicantPhoto:
          clearApplicantPhoto ? null : (applicantPhoto ?? this.applicantPhoto),
      organisationIdProof: clearOrganisationIdProof
          ? null
          : (organisationIdProof ?? this.organisationIdProof),
      organisationAddressProof: clearOrganisationAddressProof
          ? null
          : (organisationAddressProof ?? this.organisationAddressProof),
      authorisationLetter: clearAuthorisationLetter
          ? null
          : (authorisationLetter ?? this.authorisationLetter),
      registrationDocument: clearRegistrationDocument
          ? null
          : (registrationDocument ?? this.registrationDocument),
      isUploadingApplicantPhoto:
          isUploadingApplicantPhoto ?? this.isUploadingApplicantPhoto,
      isUploadingOrganisationIdProof:
          isUploadingOrganisationIdProof ?? this.isUploadingOrganisationIdProof,
      isUploadingOrganisationAddressProof:
          isUploadingOrganisationAddressProof ??
              this.isUploadingOrganisationAddressProof,
      isUploadingAuthorisationLetter:
          isUploadingAuthorisationLetter ?? this.isUploadingAuthorisationLetter,
      isUploadingRegistrationDocument: isUploadingRegistrationDocument ??
          this.isUploadingRegistrationDocument,
      progressMap: progressMap ?? this.progressMap,
    );
  }
}
