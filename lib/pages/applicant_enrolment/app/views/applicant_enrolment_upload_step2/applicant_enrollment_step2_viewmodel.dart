// applicant_enrolment_step2_view_model.dart
import 'dart:convert';
import 'dart:io';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_upload_step2/applicant_enrollment_step2_state.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;

class ApplicantEnrolmentStep2ViewModel
    extends StateNotifier<ApplicantEnrolmentStep2State> {
  ApplicantEnrolmentStep2ViewModel()
      : super(const ApplicantEnrolmentStep2State());

  // Upload methods
  Future<void> uploadApplicantPhoto(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await _uploadFile(
      documentType: 'applicant_photo',
      allowedExtensions: ['jpg', 'png'],
      onStart: () {
        state = state.copyWith(isUploadingPhoto: true);
      },
      onSuccess: (document) {
        state = state.copyWith(
          applicantPhotoPath: document.fileData,
          applicantPhotoDocument: document,
          isUploadingPhoto: false,
        );
        _validateStep2();
      },
      onError: () {
        state = state.copyWith(isUploadingPhoto: false);
      },
      context: context,
    );
  }

  Future<void> uploadPanProof(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await _uploadFile(
      documentType: 'pan_proof',
      allowedExtensions: ['jpg', 'jpeg', 'pdf', 'png'],
      onStart: () {
        state = state.copyWith(isUploadingPanProof: true);
      },
      onSuccess: (document) {
        state = state.copyWith(
          panProofPath: document.fileData,
          panProofDocument: document,
          isUploadingPanProof: false,
        );
        _validateStep2();
      },
      onError: () {
        state = state.copyWith(isUploadingPanProof: false);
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
          idProofPath: document.fileData,
          idProofDocument: document,
          isUploadingIdProof: false,
        );
        _validateStep2();
      },
      onError: () {
        state = state.copyWith(isUploadingIdProof: false);
      },
      context: context,
    );
  }

  void setIdProofType(String? idProofType) {
    state = state.copyWith(idProofType: idProofType);
    _validateStep2();
  }

  // Remove methods
  void removeApplicantPhoto() {
    state = state.copyWith(
      clearApplicantPhoto: true,
      isUploadingPhoto: false,
    );
    _removeProgress('applicant_photo');
    _validateStep2();
  }

  void removePanProof() {
    state = state.copyWith(
      clearPanProof: true,
      isUploadingPanProof: false,
    );
    _removeProgress('pan_proof');
    _validateStep2();
  }

  void removeIdProof() {
    state = state.copyWith(
      clearIdProof: true,
      isUploadingIdProof: false,
    );
    _removeProgress('id_proof');
    _validateStep2();
  }

  void _removeProgress(String documentType) {
    final updatedProgressMap = Map<String, double>.from(state.progressMap);
    updatedProgressMap.remove(documentType);
    state = state.copyWith(progressMap: updatedProgressMap);
  }

  // File upload helper method
  Future<void> _uploadFile({
    required String documentType,
    required List<String> allowedExtensions,
    required VoidCallback onStart,
    required Function(EMDocumentEntity) onSuccess,
    required VoidCallback onError,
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

  // Validation helper
  void _validateStep2() {
    final isValid = state.applicantPhotoPath != null &&
        state.applicantPhotoPath!.isNotEmpty &&
        state.panProofPath != null &&
        state.panProofPath!.isNotEmpty &&
        state.idProofType != null &&
        state.idProofType!.isNotEmpty &&
        state.idProofPath != null &&
        state.idProofPath!.isNotEmpty;

    state = state.copyWith(isStep2Valid: isValid);
  }

  // Getters for validation
  bool get isApplicantPhotoUploaded => state.applicantPhotoDocument != null;
  bool get isPanProofUploaded => state.panProofDocument != null;
  bool get isIdProofUploaded =>
      state.idProofDocument != null &&
      state.idProofType != null &&
      state.idProofType!.isNotEmpty;

  bool get isAllRequiredDocumentsUploaded {
    return isApplicantPhotoUploaded && isPanProofUploaded && isIdProofUploaded;
  }

  double get totalFileSizeInMB {
    double totalSize = 0.0;

    if (state.applicantPhotoDocument?.fileData != null) {
      totalSize +=
          _getFileSizeFromBase64(state.applicantPhotoDocument!.fileData);
    }
    if (state.panProofDocument?.fileData != null) {
      totalSize += _getFileSizeFromBase64(state.panProofDocument!.fileData);
    }
    if (state.idProofDocument?.fileData != null) {
      totalSize += _getFileSizeFromBase64(state.idProofDocument!.fileData);
    }

    return totalSize;
  }

  double _getFileSizeFromBase64(String base64Data) {
    return (base64Data.length * 0.75) / (1024 * 1024);
  }

  bool isAllDataFilled() {
    final allFilesUploaded = isAllRequiredDocumentsUploaded;
    final totalSizeInMB = totalFileSizeInMB;
    final isSizeValid = totalSizeInMB <= 10.0;
    return allFilesUploaded && isSizeValid;
  }

  // Reset method
  void reset() {
    state = const ApplicantEnrolmentStep2State();
  }
}
