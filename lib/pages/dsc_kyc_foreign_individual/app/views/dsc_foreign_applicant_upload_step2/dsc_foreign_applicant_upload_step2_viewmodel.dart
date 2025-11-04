import 'dart:convert';
import 'dart:io';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;

import 'dsc_foreign_applicant_upload_step2_state.dart';

class DscForeignApplicantUploadStep2ViewModel
    extends StateNotifier<DscForeignApplicantUploadStep2State> {
  final NavigationService navigationService;

  DscForeignApplicantUploadStep2ViewModel(this.navigationService)
      : super(const DscForeignApplicantUploadStep2State());

  void selectIdProof(String value) {
    state = state.copyWith(idProofType: value);
  }

  void selectAddressProof(String value) {
    state = state.copyWith(addressProofType: value);
  }

  Future<void> uploadApplicantPhoto(BuildContext context, WidgetRef ref) async {
    await _uploadFile(
      documentType: 'applicant_photo',
      allowedExtensions: ['jpg', 'png'],
      onStart: () => state = state.copyWith(isUploadingApplicantPhoto: true),
      onSuccess: (doc) => state = state.copyWith(
        applicantPhoto: doc,
        isUploadingApplicantPhoto: false,
      ),
      onError: () => state = state.copyWith(isUploadingApplicantPhoto: false),
      context: context,
    );
  }

  Future<void> uploadIdProof(BuildContext context, WidgetRef ref) async {
    await _uploadFile(
      documentType: 'id_proof',
      allowedExtensions: ['jpg', 'jpeg', 'pdf', 'png'],
      onStart: () => state = state.copyWith(isUploadingIdProof: true),
      onSuccess: (doc) => state = state.copyWith(
        idProof: doc,
        isUploadingIdProof: false,
      ),
      onError: () => state = state.copyWith(isUploadingIdProof: false),
      context: context,
    );
  }

  Future<void> uploadAddressProof(BuildContext context, WidgetRef ref) async {
    await _uploadFile(
      documentType: 'address_proof',
      allowedExtensions: ['jpg', 'jpeg', 'pdf', 'png'],
      onStart: () => state = state.copyWith(isUploadingAddressProof: true),
      onSuccess: (doc) => state = state.copyWith(
        addressProof: doc,
        isUploadingAddressProof: false,
      ),
      onError: () => state = state.copyWith(isUploadingAddressProof: false),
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

        final base64Data = base64Encode(await file.readAsBytes());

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
    for (double p = 0.2; p < 1.0; p += 0.1) {
      await Future.delayed(const Duration(milliseconds: 300));
      _updateProgress(documentType, p);
    }
  }

  void _updateProgress(String documentType, double progress) {
    final updated = Map<String, double>.from(state.progressMap);
    updated[documentType] = progress;
    state = state.copyWith(progressMap: updated);
  }

  void onSubmit() {
    // Call the API to submit the documents
    state = state.copyWith(
      isSubmitting: true,
      submissionError: null,
    );
    // Simulate API call
    Future.delayed(const Duration(seconds: 2), () {
      // Simulate success response
      state = state.copyWith(
        isSubmitting: false,
        submissionError: null,
      );

      navigationService.navigateTo('/kyc-application');
    });
  }

  bool get isFormValid {
    return state.addressProofType.isNotEmpty &&
        state.idProofType.isNotEmpty &&
        state.applicantPhoto != null &&
        state.addressProof != null &&
        state.idProof != null;
  }
}
