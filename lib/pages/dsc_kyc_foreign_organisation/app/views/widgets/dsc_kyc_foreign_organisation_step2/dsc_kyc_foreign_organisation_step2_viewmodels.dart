import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'dsc_kyc_foreign_organisation_step2_state.dart';

class DscKycForeignOrganisationStep2Viewmodels
    extends StateNotifier<DscKycForeignOrganisationStep2State> {
  DscKycForeignOrganisationStep2Viewmodels()
      : super(DscKycForeignOrganisationStep2State.initial());

  Future<void> uploadDocument(
    String key,
    BuildContext context,
    WidgetRef ref,
    void Function(DscKycForeignOrganisationStep2State, EMDocumentEntity)
        onSuccess,
    void Function(DscKycForeignOrganisationStep2State) onUploading,
    void Function(DscKycForeignOrganisationStep2State) onCancel,
    List<String> allowedExtensions,
  ) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: allowedExtensions,
    );

    if (result == null || result.files.isEmpty) {
      onCancel(state);
      state = state.copyWith(progressMap: {...state.progressMap, key: 0.0});
      return;
    }

    final picked = result.files.first;
    final bytes = picked.bytes ?? await File(picked.path!).readAsBytes();
    final doc = EMDocumentEntity(
      documentId: key,
      title: picked.name,
      status: 'uploaded',
      createdDate: DateTime.now(),
      fileData: base64Encode(bytes),
      sectionIndex: 0,
    );

    onUploading(state);

    await _fakeUpload(
      doc,
      onProgress: (p) => state = state.copyWith(
        progressMap: {...state.progressMap, key: p},
      ),
    );

    onSuccess(state, doc);
  }

  void removeDocument(String key) {
    final newProgressMap = Map<String, double>.from(state.progressMap);
    newProgressMap.remove(key);

    switch (key) {
      case 'applicant_photo':
        state = state.copyWith(
          progressMap: newProgressMap,
          clearApplicantPhoto: true,
          isUploadingApplicantPhoto: false,
        );
        break;
      case 'organisation_id_proof':
        state = state.copyWith(
          progressMap: newProgressMap,
          clearOrganisationIdProof: true,
          isUploadingOrganisationIdProof: false,
        );
        break;
      case 'organisation_address_proof':
        state = state.copyWith(
          progressMap: newProgressMap,
          clearOrganisationAddressProof: true,
          isUploadingOrganisationAddressProof: false,
        );
        break;
      case 'authorisation_letter':
        state = state.copyWith(
          progressMap: newProgressMap,
          clearAuthorisationLetter: true,
          isUploadingAuthorisationLetter: false,
        );
        break;
      case 'registration_document':
        state = state.copyWith(
          progressMap: newProgressMap,
          clearRegistrationDocument: true,
          isUploadingRegistrationDocument: false,
        );
        break;
    }
  }

  Future<void> uploadApplicantPhoto(BuildContext context, WidgetRef ref) async {
    await uploadDocument(
      'applicant_photo',
      context,
      ref,
      (s, doc) => state = s.copyWith(
        applicantPhoto: doc,
        isUploadingApplicantPhoto: false,
      ),
      (s) => state = s.copyWith(isUploadingApplicantPhoto: true),
      (s) => state = s.copyWith(isUploadingApplicantPhoto: false),
      ['jpg', 'png'],
    );
  }

  void removeApplicantPhoto() => removeDocument('applicant_photo');

  Future<void> uploadOrganisationIdProof(
      BuildContext context, WidgetRef ref) async {
    await uploadDocument(
      'organisation_id_proof',
      context,
      ref,
      (s, doc) => state = s.copyWith(
        organisationIdProof: doc,
        isUploadingOrganisationIdProof: false,
      ),
      (s) => state = s.copyWith(isUploadingOrganisationIdProof: true),
      (s) => state = s.copyWith(isUploadingOrganisationIdProof: false),
      ['jpg', 'jpeg', 'pdf', 'png'],
    );
  }

  void removeOrganisationIdProof() => removeDocument('organisation_id_proof');

  Future<void> uploadOrganisationAddressProof(
      BuildContext context, WidgetRef ref) async {
    await uploadDocument(
      'organisation_address_proof',
      context,
      ref,
      (s, doc) => state = s.copyWith(
        organisationAddressProof: doc,
        isUploadingOrganisationAddressProof: false,
      ),
      (s) => state = s.copyWith(isUploadingOrganisationAddressProof: true),
      (s) => state = s.copyWith(isUploadingOrganisationAddressProof: false),
      ['jpg', 'jpeg', 'pdf', 'png'],
    );
  }

  void removeOrganisationAddressProof() =>
      removeDocument('organisation_address_proof');

  Future<void> uploadAuthorisationLetter(
      BuildContext context, WidgetRef ref) async {
    await uploadDocument(
      'authorisation_letter',
      context,
      ref,
      (s, doc) => state = s.copyWith(
        authorisationLetter: doc,
        isUploadingAuthorisationLetter: false,
      ),
      (s) => state = s.copyWith(isUploadingAuthorisationLetter: true),
      (s) => state = s.copyWith(isUploadingAuthorisationLetter: false),
      ['jpg', 'jpeg', 'pdf', 'png'],
    );
  }

  void removeAuthorisationLetter() => removeDocument('authorisation_letter');

  Future<void> uploadRegistrationDocument(
      BuildContext context, WidgetRef ref) async {
    await uploadDocument(
      'registration_document',
      context,
      ref,
      (s, doc) => state = s.copyWith(
        registrationDocument: doc,
        isUploadingRegistrationDocument: false,
      ),
      (s) => state = s.copyWith(isUploadingRegistrationDocument: true),
      (s) => state = s.copyWith(isUploadingRegistrationDocument: false),
      ['jpg', 'jpeg', 'pdf', 'png'],
    );
  }

  void removeRegistrationDocument() => removeDocument('registration_document');

  Future<void> _fakeUpload(EMDocumentEntity file,
      {required void Function(double) onProgress}) async {
    const totalSteps = 20;
    for (var i = 1; i <= totalSteps; i++) {
      await Future.delayed(Duration(milliseconds: 50));
      onProgress(i / totalSteps);
    }
  }
}
