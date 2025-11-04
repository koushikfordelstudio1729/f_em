import 'dart:convert';
import 'dart:io';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_upload_file_step4/authorized_signatory_enrolment_upload_file_step4_state.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;

class AuthorizedSignatoryEnrolmentUploadFileStep4Viewmodel
    extends StateNotifier<AuthorizedSignatoryEnrolmentUploadFileStep4State> {
  AuthorizedSignatoryEnrolmentUploadFileStep4Viewmodel()
      : super(AuthorizedSignatoryEnrolmentUploadFileStep4State.initial());

  void setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }

  void updateSignatoryProofType(String type, WidgetRef ref) {
    state = state.copyWith(signatoryProofType: type);
    _validateForm();
  }

  void updateIdProofType(String type, WidgetRef ref) {
    state = state.copyWith(idProofType: type);
    _validateForm();
  }

  void _validateForm() {
    final isValid = _isAllDataFilled();
    state = state.copyWith(isFormValid: isValid);
  }

  bool _isAllDataFilled() {
    final isSignatoryPhotoUploaded = state.signatoryPhoto != null;
    final isSignatoryProofUploaded =
        state.signatoryProof != null && state.signatoryProofType.isNotEmpty;
    final isIdProofUploaded =
        state.idProof != null && state.idProofType.isNotEmpty;

    final allFilesUploaded = isSignatoryPhotoUploaded &&
        isSignatoryProofUploaded &&
        isIdProofUploaded;

    final totalSizeInMB = _getTotalFileSizeInMB();
    final isSizeValid = totalSizeInMB <= 10.0;

    return allFilesUploaded && isSizeValid;
  }

  double _getTotalFileSizeInMB() {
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
    // Removed hsmDeclaration since it's not in the UI

    return totalSize;
  }

  double _getFileSizeFromBase64(String base64Data) {
    return (base64Data.length * 0.75) / (1024 * 1024);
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
        _validateForm();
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
        _validateForm();
      },
      onError: () {
        state = state.copyWith(isUploadingSignatoryProof: false);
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
        _validateForm();
      },
      onError: () {
        state = state.copyWith(isUploadingIdProof: false);
      },
      context: context,
    );
  }

  void removeSignatoryPhoto(WidgetRef ref) {
    state = state.copyWith(
      clearSignatoryPhoto: true,
      isUploadingSignatoryPhoto: false,
    );
    _removeProgress('signatory_photo');
    _validateForm();
  }

  void removeSignatoryProof(WidgetRef ref) {
    state = state.copyWith(
      clearSignatoryProof: true,
      isUploadingSignatoryProof: false,
    );
    _removeProgress('signatory_proof');
    _validateForm();
  }

  void removeIdProof(WidgetRef ref) {
    state = state.copyWith(
      clearIdProof: true,
      isUploadingIdProof: false,
    );
    _removeProgress('id_proof');
    _validateForm();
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

  void _removeProgress(String documentType) {
    final updatedProgressMap = Map<String, double>.from(state.progressMap);
    updatedProgressMap.remove(documentType);
    state = state.copyWith(progressMap: updatedProgressMap);
  }
}
