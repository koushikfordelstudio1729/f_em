import 'dart:convert';
import 'dart:io';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/providers/organization_details_di.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_upload_file_step3/dsc_for_organisation_upload_file_step3_state.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;

class DscForOrganisationUploadFileStep3Viewmodel
    extends StateNotifier<DscForOrganisationUploadFileStep3State> {
  DscForOrganisationUploadFileStep3Viewmodel()
      : super(DscForOrganisationUploadFileStep3State.initial());

  void setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }

  void updateSignatoryProofType(String type, WidgetRef ref) {
    state = state.copyWith(signatoryProofType: type);
    _validateStep3Form(ref);
  }

  void updateIdProofType(String type, WidgetRef ref) {
    state = state.copyWith(idProofType: type);
    _validateStep3Form(ref);
  }

  void updateHsmDeclarationType(String type, WidgetRef ref) {
    state = state.copyWith(hsmDeclarationType: type);
    _validateStep3Form(ref);
  }

  Future<void> uploadSignatoryPhoto(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await _uploadFile(
      documentType: 'signatory_photo',
      allowedExtensions: ['jpg', 'png'],
      onStart: () {
        state = state.copyWith(isUploadingSignatoryPhoto: true);
      },
      onSuccess: (document) {
        state = state.copyWith(
          signatoryPhoto: document,
          isUploadingSignatoryPhoto: false,
        );
        _validateStep3Form(ref);
      },
      onError: () {
        state = state.copyWith(isUploadingSignatoryPhoto: false);
      },
      context: context,
    );
  }

  Future<void> uploadSignatoryProof(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await _uploadFile(
      documentType: 'signatory_proof',
      allowedExtensions: ['jpg', 'jpeg', 'pdf', 'png'],
      onStart: () {
        state = state.copyWith(isUploadingSignatoryProof: true);
      },
      onSuccess: (document) {
        state = state.copyWith(
          signatoryProof: document,
          isUploadingSignatoryProof: false,
        );
        _validateStep3Form(ref);
      },
      onError: () {
        state = state.copyWith(isUploadingSignatoryProof: false);
      },
      context: context,
    );
  }

  Future<void> uploadBankStatement(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await _uploadFile(
      documentType: 'bank_statement',
      allowedExtensions: ['jpg', 'jpeg', 'pdf', 'png'],
      onStart: () {
        state = state.copyWith(isUploadingBankStatement: true);
      },
      onSuccess: (document) {
        state = state.copyWith(
          bankStatement: document,
          isUploadingBankStatement: false,
        );
        _validateStep3Form(ref);
      },
      onError: () {
        state = state.copyWith(isUploadingBankStatement: false);
      },
      context: context,
    );
  }

  Future<void> uploadPAN(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await _uploadFile(
      documentType: 'pan',
      allowedExtensions: ['jpg', 'jpeg', 'pdf', 'png'],
      onStart: () {
        state = state.copyWith(isUploadingPan: true);
      },
      onSuccess: (document) {
        state = state.copyWith(
          pan: document,
          isUploadingPan: false,
        );
        _validateStep3Form(ref);
      },
      onError: () {
        state = state.copyWith(isUploadingPan: false);
      },
      context: context,
    );
  }

  Future<void> uploadIncorporationCertificate(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await _uploadFile(
      documentType: 'incorporation_certificate',
      allowedExtensions: ['jpg', 'jpeg', 'pdf', 'png'],
      onStart: () {
        state = state.copyWith(isUploadingIncorporationCertificate: true);
      },
      onSuccess: (document) {
        state = state.copyWith(
          incorporationCertificate: document,
          isUploadingIncorporationCertificate: false,
        );
        _validateStep3Form(ref);
      },
      onError: () {
        state = state.copyWith(isUploadingIncorporationCertificate: false);
      },
      context: context,
    );
  }

  Future<void> uploadIdProof(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await _uploadFile(
      documentType: 'id_proof',
      allowedExtensions: ['jpg', 'jpeg', 'pdf', 'png'],
      onStart: () {
        state = state.copyWith(isUploadingIdProof: true);
      },
      onSuccess: (document) {
        state = state.copyWith(
          idProof: document,
          isUploadingIdProof: false,
        );
        _validateStep3Form(ref);
      },
      onError: () {
        state = state.copyWith(isUploadingIdProof: false);
      },
      context: context,
    );
  }

  Future<void> uploadHsmDeclaration(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await _uploadFile(
      documentType: 'hsm_declaration',
      allowedExtensions: ['jpg', 'jpeg', 'pdf', 'png'],
      onStart: () {
        state = state.copyWith(isUploadingHsmDeclaration: true);
      },
      onSuccess: (document) {
        state = state.copyWith(
          hsmDeclaration: document,
          isUploadingHsmDeclaration: false,
        );
        _validateStep3Form(ref);
      },
      onError: () {
        state = state.copyWith(isUploadingHsmDeclaration: false);
      },
      context: context,
    );
  }

  Future<void> _uploadFile({
    required String documentType,
    required List<String> allowedExtensions,
    required Function() onStart,
    required Function(EMDocumentEntity) onSuccess,
    required Function() onError,
    required BuildContext context,
  }) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: allowedExtensions,
        allowMultiple: false,
      );
      onStart();

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final fileName = result.files.single.name;
        final fileExtension = path.extension(fileName).toLowerCase();

        if (!allowedExtensions.contains(fileExtension.replaceFirst('.', ''))) {
          throw Exception(
              'Invalid file type. Allowed types: ${allowedExtensions.join(', ')}');
        }

        final fileSize = await file.length();
        if (fileSize > 10 * 1024 * 1024) {
          ScaffoldMessenger.of(context).showSnackBar(
            const ErrorSnackbarWidget(message: 'File size exceeds 10MB limit')
                .createSnackBar(),
          );
          state = state.copyWith(fileSizeLimitExceeded: true);
          throw Exception('File size exceeds 10MB limit');
        }

        _updateProgress(documentType, 0.1);

        await _simulateUploadProgress(documentType);

        final fileBytes = await file.readAsBytes();
        final base64Data = base64Encode(fileBytes);

        final document = EMDocumentEntity(
          documentId: DateTime.now().millisecondsSinceEpoch.toString(),
          title: fileName,
          status: "ready",
          createdDate: DateTime.now(),
          fileData: base64Data,
          sectionIndex: 0,
        );

        _updateProgress(documentType, 1.0);

        onSuccess(document);
      } else {
        onError();
      }
    } catch (e) {
      onError();
    }
  }

  Future<void> _simulateUploadProgress(String documentType) async {
    for (double progress = 0.2; progress < 1.0; progress += 0.1) {
      await Future.delayed(const Duration(milliseconds: 300));
      _updateProgress(documentType, progress);
    }
  }

  void _updateProgress(String documentType, double progress) {
    final updatedProgressMap = Map<String, double>.from(state.progressMap);
    updatedProgressMap[documentType] = progress;
    state = state.copyWith(progressMap: updatedProgressMap);
  }

  void removeSignatoryPhoto(
    WidgetRef ref,
  ) {
    state = state.copyWith(
      clearSignatoryPhoto: true,
      isUploadingSignatoryPhoto: false,
    );
    _removeProgress('signatory_photo');
    _validateStep3Form(ref);
  }

  void removeSignatoryProof(
    WidgetRef ref,
  ) {
    state = state.copyWith(
      clearSignatoryProof: true,
      isUploadingSignatoryProof: false,
    );
    _removeProgress('signatory_proof');
    _validateStep3Form(ref);
  }

  void removeBankStatement(
    WidgetRef ref,
  ) {
    state = state.copyWith(
      clearBankStatement: true,
      isUploadingBankStatement: false,
    );
    _removeProgress('bank_statement');
    _validateStep3Form(ref);
  }

  void removePAN(
    WidgetRef ref,
  ) {
    state = state.copyWith(
      clearPan: true,
      isUploadingPan: false,
    );
    _removeProgress('pan');
    _validateStep3Form(ref);
  }

  void removeIncorporationCertificate(
    WidgetRef ref,
  ) {
    state = state.copyWith(
      clearIncorporationCertificate: true,
      isUploadingIncorporationCertificate: false,
    );
    _removeProgress('incorporation_certificate');
    _validateStep3Form(ref);
  }

  void removeIdProof(
    WidgetRef ref,
  ) {
    state = state.copyWith(
      clearIdProof: true,
      isUploadingIdProof: false,
    );
    _removeProgress('id_proof');
    _validateStep3Form(ref);
  }

  void removeHsmDeclaration(
    WidgetRef ref,
  ) {
    state = state.copyWith(
      clearHsmDeclaration: true,
      isUploadingHsmDeclaration: false,
    );
    _removeProgress('hsm_declaration');
    _validateStep3Form(ref);
  }

  void _removeProgress(String documentType) {
    final updatedProgressMap = Map<String, double>.from(state.progressMap);
    updatedProgressMap.remove(documentType);
    state = state.copyWith(progressMap: updatedProgressMap);
  }

  void downloadHsmTemplate() {
    print('Downloading HSM template...');
  }

  bool get isSignatoryPhotoUploaded => state.signatoryPhoto != null;
  bool get isSignatoryProofUploaded =>
      state.signatoryProof != null && state.signatoryProofType.isNotEmpty;
  bool get isIdProofUploaded =>
      state.idProof != null && state.idProofType.isNotEmpty;
  bool get isHsmDeclarationUploaded =>
      state.hsmDeclaration != null && state.hsmDeclarationType.isNotEmpty;
  bool get isPanUploaded => state.pan != null;
  bool get isBankStatementUploaded => state.bankStatement != null;
  bool get isIncorporationCertificateUploaded =>
      state.incorporationCertificate != null;

  bool get isAllRequiredDocumentsUploaded {
    return isSignatoryPhotoUploaded &&
        isSignatoryProofUploaded &&
        isIdProofUploaded &&
        isHsmDeclarationUploaded &&
        isPanUploaded &&
        isIncorporationCertificateUploaded;
  }

  double get totalFileSizeInMB {
    double totalSize = 0.0;

    if (state.signatoryPhoto?.fileData != null) {
      totalSize += _getFileSizeFromBase64(state.signatoryPhoto!.fileData);
    }
    if (state.signatoryProof?.fileData != null) {
      totalSize += _getFileSizeFromBase64(state.signatoryProof!.fileData);
    }
    if (state.idProof?.fileData != null) {
      totalSize += _getFileSizeFromBase64(state.idProof!.fileData);
    }
    if (state.hsmDeclaration?.fileData != null) {
      totalSize += _getFileSizeFromBase64(state.hsmDeclaration!.fileData);
    }
    if (state.pan?.fileData != null) {
      totalSize += _getFileSizeFromBase64(state.pan!.fileData);
    }
    if (state.incorporationCertificate?.fileData != null) {
      totalSize +=
          _getFileSizeFromBase64(state.incorporationCertificate!.fileData);
    }
    if (state.bankStatement?.fileData != null) {
      totalSize += _getFileSizeFromBase64(state.bankStatement!.fileData);
    }

    return totalSize;
  }

  double _getFileSizeFromBase64(String base64Data) {
    return (base64Data.length * 0.75) / (1024 * 1024);
  }


  bool isAllDataFilled(WidgetRef ref) {
    final organisationState = ref.read(organizationDetailsProvider);
    final isCompany =
        organisationState.organizationType?.toLowerCase() == 'company';

    bool commonDocumentsUploaded = isSignatoryPhotoUploaded &&
        isSignatoryProofUploaded &&
        isIdProofUploaded;

    if (isCompany) {
      bool companyDocumentsUploaded = isBankStatementUploaded &&
          isPanUploaded &&
          isIncorporationCertificateUploaded;

      final totalSizeInMB = totalFileSizeInMB;
      final isSizeValid = totalSizeInMB <= 10.0;

      return commonDocumentsUploaded && companyDocumentsUploaded && isSizeValid;
    } else {
      bool nonCompanyDocumentsUploaded = isHsmDeclarationUploaded;

      final totalSizeInMB = totalFileSizeInMB;
      final isSizeValid = totalSizeInMB <= 10.0;

      return commonDocumentsUploaded &&
          nonCompanyDocumentsUploaded &&
          isSizeValid;
    }
  }

  void _validateStep3Form(WidgetRef ref) {
    final mainViewModel = ref.read(organizationDetailsProvider.notifier);
    mainViewModel.updateFormValidity(ref);
  }
}
