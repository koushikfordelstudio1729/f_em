import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widgets/hsm_pin_form.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/viewmodel/add_signature_state.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/add_signature_entity.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/usecases/get_my_signature_usecase.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/usecases/perform_esign_v3_usecase.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/usecases/send_otp_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/e_sign_params_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/perform_esign_v3_dto.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/hsm_certificate_entity.dart';
import 'package:em_signer_flutter/commons/domain/usecases/get_hsm_certificate_list_usecase.dart';
import 'package:em_signer_flutter/commons/domain/usecases/set_hsm_certificate_pin_usecase.dart';
import 'package:em_signer_flutter/commons/domain/usecases/validate_hsm_certificate_pin_usecase.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/services/location_service.dart';
import 'package:em_signer_flutter/commons/utils/services/notification_service.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/envelope_initiation_confirm_bottomsheet.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../pages/all_envelopes/domain/entities/bulk_eign_my_signature_entity.dart';
import '../../../../utils/open_custom_bottom_sheet.dart';
import '../view/widgets/bulk_sign_widgets/bulk_sing_confirm_widget.dart';

class SignatureViewModel extends StateNotifier<SignatureState>
    with ResettableNotifier<SignatureState> {
  final NotificationService _notificationService;
  final LocationService _locationService;
  final SendOtpUsecase _sendOtpUsecase;
  final GetHsmCertificateListUsecase _getHsmCertificateListUsecase;
  final ValidateHsmCertificatePinUsecase _validateCertificatePinUsecase;
  final SetHsmCertificatePinUsecase _setCertificatePinUsecase;
  final Ref ref;
  final PerformEsignV3Usecase _performEsignV3Usecase;
  final GetMySignatureUsecase _getMySignatureUsecase;
  bool _mounted = true;

  SignatureViewModel(
    this._notificationService,
    this._locationService,
    this._sendOtpUsecase,
    this._getHsmCertificateListUsecase,
    this._validateCertificatePinUsecase,
    this._setCertificatePinUsecase,
    this.ref,
    this._performEsignV3Usecase,
    this._getMySignatureUsecase,
  ) : super(SignatureState()) {
    initialize();
  }

  // bool _isInitialized = false;

  // Future<void> ensureInitialized() async {
  //   if (!_isInitialized && _mounted) {
  //     await initialize();
  //     _isInitialized = true;
  //   }
  // }

  @override
  void dispose() {
    _mounted = false;
    super.dispose();
  }

  @override
  reset() {
    state = SignatureState();
  }

  void _safeSetState(SignatureState Function(SignatureState) updater) {
    if (_mounted) {
      state = updater(state);
    }
  }

  Future<void> initialize() async {
    startLoading();
    try {
      await setMyInitials();
      await getLocation();
      await getMySignatures();

      final hsmEnabled = ref.read(authProvider).user!.isHsmEnabled ?? false;
      final azureKeyValutEnabled =
          ref.read(authProvider).user!.isAzureKeyVaultEnabled ?? false;
      if (azureKeyValutEnabled || hsmEnabled) {
        await getHsmCertificateList();
      }
    } catch (e) {
      if (_mounted) {
        _notificationService.showErrorSnackBar(e.toString());
      }
    } finally {
      stopLoading();
    }
  }

  Future<void> getMySignatures() async {
    if (!_mounted) return;

    try {
      final mySignatures = await _getMySignatureUsecase();

      // Filter out null values before updating the state
      final filteredSignatures =
          mySignatures.where((signature) => signature.isNotEmpty).toList();

      if (!_mounted) return;
      _safeSetState(
          (state) => state.copyWith(mySignatures: filteredSignatures));
      // state = state.copyWith(mySignatures: filteredSignatures);
    } on CustomException catch (e) {
      print('Error getting my signatures: $e');
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      if (_mounted) {
        _notificationService.showErrorSnackBar(e.toString());
      }
    }
  }

  Future<void> setMyInitials() async {
    try {
      final myInitials = ref.read(authProvider).user!.initials;
      if (myInitials.isEmpty) {
        return;
      }

      state = state.copyWith(userInitials: myInitials.trim());
    } on CustomException catch (e) {
      print('Error getting my initials: $e');
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      if (_mounted) {
        _notificationService.showErrorSnackBar(e.toString());
      }
    }
  }

  Future<void> getHsmCertificateList() async {
    try {
      final hsmCertificates = await _getHsmCertificateListUsecase.call();

      state = state.copyWith(hsmCertificates: hsmCertificates);
    } on CustomException catch (e) {
      print('Error getting HSM certificates: $e');

      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      print('Error getting HSM certificates: $e');
      _notificationService.showErrorSnackBar(e.toString());
    }
  }

  handleHsmCertificateSelection(
      HsmCertificateEntity hsmCertificate, BuildContext context) async {
    print('Debug: Entering handleHsmCertificateSelection');
    print('Debug: Certificate details - ${hsmCertificate.toString()}');

    if (hsmCertificate.isOrgBased) {
      print('Debug: Certificate is org based');
      state = state.copyWith(
        selectedHsmCertificate: hsmCertificate,
        selectedHsmCertificateId: hsmCertificate.profileId,
      );
      print('Debug: State updated for org based certificate');
      // No need to pop here as TextfieldDropdown will handle it
    } else {
      print('Debug: Certificate is not org based');

      // Wait for the certificate selection bottom sheet to close
      await Future.delayed(const Duration(milliseconds: 100));

      if (!context.mounted) {
        print('Debug: Context is not mounted after delay');
        return;
      }

      if (hsmCertificate.password) {
        print('Debug: Password is set - Validating PIN form');
        openCustomBottomSheet(
          context: context,
          child: HsmPinForm(
            isValidating: true,
            hsmCertificate: hsmCertificate,
          ),
        );
      } else {
        print('Debug: password not set - set PIN form');
        openCustomBottomSheet(
          context: context,
          child: HsmPinForm(
            isValidating: false,
            hsmCertificate: hsmCertificate,
          ),
        );
      }
    }
  }

  handleCertificatePinValidation(BuildContext context,
      HsmCertificateEntity hsmCertificate, String pin) async {
    state = state.copyWith(isLoading: true);
    try {
      final response =
          await _validateCertificatePinUsecase.call(hsmCertificate, pin);
      if (response) {
        state = state.copyWith(
            selectedHsmCertificate: hsmCertificate,
            selectedHsmCertificateId: hsmCertificate.profileId,
            selectedHsmCertificatePin: pin);
        Navigator.pop(context);
      } else {
        _notificationService.showErrorSnackBar('Invalid certificate pin');
      }
    } catch (e) {
      print('Error validating certificate pin: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  handleSetCertificatePin(BuildContext context,
      HsmCertificateEntity hsmCertificate, String pin) async {
    state = state.copyWith(isLoading: true);
    try {
      final response =
          await _setCertificatePinUsecase.call(hsmCertificate, pin);
      if (response) {
        final updatedCertificates = (state.hsmCertificates ?? []).map((cert) {
          if (cert.profileId == hsmCertificate.profileId) {
            return cert.copyWith(password: true);
          }
          return cert;
        }).toList();

        final updatedCertificate = hsmCertificate.copyWith(password: true);

        Navigator.pop(context);
        state = state.copyWith(hsmCertificates: updatedCertificates);
        handleHsmCertificateSelection(updatedCertificate, context);
      } else {
        _notificationService.showErrorSnackBar('Password could not be set');
      }
    } catch (e) {
      print('Error validating certificate pin: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void startLoading() {
    _safeSetState((state) => state.copyWith(isLoading: true));
  }

  void stopLoading() {
    _safeSetState((state) => state.copyWith(isLoading: false));
  }

  void resetLocationAndReason() async {
    state = state.copyWith(
        location: await _locationService.getLocation(),
        signingReason: '',
        showVisualAppearence: false);
  }

  // Update handleTabChange to handle initials mode
  void handleTabChange(int index, String currentName) {
    // Adjust index if in initials mode (since there's no "My Signatures" tab)
    final adjustedIndex = state.isInitials ? index : index;

    switch (adjustedIndex) {
      case 0: // Sample Signatures
        if (currentName.isNotEmpty) {
          startTypedSignature(currentName, 'Kristi');
        }
        break;
      case 1: // Draw
        startDrawSignature(currentName.isNotEmpty
            ? currentName
            : state.isInitials
                ? 'Initials'
                : 'Signature');
        break;
      case 2: // Upload
        startUploadSignature();
        break;
      case 3: // My Signatures (only for signatures, not initials)
        if (!state.isInitials) {
          if (state.mySignatures.isNotEmpty) {
            final firstSignature = state.mySignatures[0];
            // Set the active signature to the first one from the mySignatures list
            final signatureEntity = SignatureEntity(
              id: 'signature_${DateTime.now().millisecondsSinceEpoch}',
              name:
                  firstSignature, // Assuming the signature is stored as base64 string
              type: eSignatureType.mySignatures,
              base64Data: firstSignature, // or retrieve it from state if needed
              status: 'ready',
              isComplete: true,
            );
            state = state.copyWith(activeSignature: signatureEntity);
          }
        }
        break;
    }
    state = state.copyWith(currentTabIndex: index);
  }

  // Update getTabHeight to handle initials mode
  double getTabHeight() {
    return state.currentTabIndex == 1 ? 472 : 568;
  }

  // Name handling
  void onNameChanged(String name) {
    if (state.currentTabIndex == 0) {
      startTypedSignature(name, 'Kristi');
    }
  }

  // Reset handling
  void resetSignature(TextEditingController nameController) {
    nameController.clear();
    if (state.currentTabIndex == 1) {
      startDrawSignature(state.isInitials ? 'Initials' : 'Signature');
    } else if (state.currentTabIndex == 0) {
      startTypedSignature('', 'Kristi');
    } else {
      startUploadSignature();
    }
  }

  startUploadSignature() {
    state = state.copyWith(uploadedFiles: []);
  }

  // Apply handling
  bool canApplySignature() {
    final signature = state.activeSignature;
    if (signature != null) print('active signature: ${signature.name}');
    if (signature == null) return false;

    // Check for default/empty names
    if (signature.name.isEmpty ||
        signature.name == 'Your Name' ||
        signature.name == 'Your Initials') {
      return false;
    }

    final hsmEnabled = ref.read(authProvider).user!.isHsmEnabled ?? false;
    if (hsmEnabled) {
      if (state.selectedHsmCertificate == null) return false;

      if (state.selectedHsmCertificate!.isOrgBased) {
        return state.selectedHsmCertificateId != null &&
            state.selectedHsmCertificateId! != -1;
      } else {
        return state.selectedHsmCertificateId != null &&
            state.selectedHsmCertificateId! != -1 &&
            state.selectedHsmCertificatePin != null &&
            state.selectedHsmCertificatePin!.isNotEmpty;
      }
    }

    switch (signature.type) {
      case eSignatureType.drawn:
        return signature.points.isNotEmpty;
      case eSignatureType.typed:
        return signature.isComplete && signature.base64Data != null;
      case eSignatureType.uploaded:
        return state.uploadedFiles.isNotEmpty;
      case eSignatureType.mySignatures:
        return state.selectedMySignature != null &&
            state.selectedMySignature!.isNotEmpty;
    }
  }

  // Typed signature methods
  void startTypedSignature(String text, String fontFamily) {
    final isInitialsMode = state.isInitials;

    // Handle max length for initials
    if (isInitialsMode && text.length > 5) {
      text = text.substring(0, 5);
    }

    final newSignature = SignatureEntity(
      id: 'signature_${DateTime.now().millisecondsSinceEpoch}',
      name: text,
      type: eSignatureType.typed,
      fontFamily: fontFamily,
    );

    state = state.copyWith(activeSignature: newSignature);
    _generateTypedSignatureImage(text, fontFamily);
  }

  Future<void> _generateTypedSignatureImage(
      String text, String fontFamily) async {
    if (state.activeSignature == null) return;

    try {
      // Use the actual input text
      final textToUse = text.isEmpty ? 'Your Name' : text;

      final textPainter = TextPainter(
        text: TextSpan(
          text: textToUse, // Use the actual text
          style: GoogleFonts.getFont(
            fontFamily,
            fontSize: 48, // Keep the larger size for better quality
            color: Colors.black,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();

      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);

      // Create white background
      final paint = Paint()..color = Colors.white;
      canvas.drawRect(
        Rect.fromLTWH(0, 0, textPainter.width + 20, textPainter.height + 20),
        paint,
      );

      // Draw text
      textPainter.paint(canvas, const Offset(10, 10));

      final picture = recorder.endRecording();
      final image = await picture.toImage(
        (textPainter.width + 20).ceil(),
        (textPainter.height + 20).ceil(),
      );

      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData != null) {
        final base64Data = base64Encode(byteData.buffer.asUint8List());

        final updatedSignature = state.activeSignature!.copyWith(
          base64Data: base64Data,
          name: textToUse, // Make sure to store the actual text
          status: 'ready',
          isComplete: true,
        );
        state = state.copyWith(activeSignature: updatedSignature);
      }
    } catch (e) {
      print('Error generating signature image: $e');
      final errorSignature = state.activeSignature!.copyWith(status: 'error');
      state = state.copyWith(activeSignature: errorSignature);
    }
  }

  Future<void> pickAndProcessSignature() async {
    final picker = ImagePicker();
    try {
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (image != null) {
        // Check file size (200KB limit)
        final fileBytes = await image.readAsBytes();
        final fileSizeInKB = fileBytes.length / 1024;

        if (fileSizeInKB > 200) {
          // File is too large
          _notificationService.showErrorSnackBar(
              'Image is too large. Please select an image under 200KB.');

          return;
        }

        final fileName = image.name.split('/').last;

        final file = UploadedSignatureFile(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: fileName,
          path: image.path,
        );

        // Append the new file to the existing uploaded files
        state = state.copyWith(
          uploadedFiles: [...state.uploadedFiles, file],
        );

        await _processUploadedFile(file);
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  void setActiveSignature(SignatureEntity signature) {
    // If the signature is from saved signatures, get the full version
    final savedSignature = state.savedSignatures[signature.id];
    if (savedSignature != null) {
      state = state.copyWith(activeSignature: savedSignature);
    } else {
      state = state.copyWith(activeSignature: signature);
    }
  }

  Future<void> _processUploadedFile(UploadedSignatureFile file) async {
    try {
      final File imageFile = File(file.path);
      final int fileSize = await imageFile.length();
      int bytesRead = 0;
      List<int> fileBytes = [];

      final fileStream = imageFile.openRead();
      await for (final chunk in fileStream) {
        fileBytes.addAll(chunk);
        bytesRead += chunk.length;
        double progress = bytesRead / fileSize;
        _updateFileProgress(file.id, progress);
      }

      final base64Data = base64Encode(fileBytes);

      // Create a SignatureEntity for the file
      final signature = SignatureEntity(
        id: file.id,
        name: file.name,
        type: eSignatureType.uploaded,
        base64Data: base64Data,
        status: 'ready',
        isComplete: true,
      );

      // Update the active signature
      setActiveSignature(signature);
    } catch (e) {
      print('Error processing uploaded file: $e');
      _updateFileProgress(file.id, 0, status: 'error');
    }
  }

  void _updateFileProgress(String fileId, double progress, {String? status}) {
    final updatedFiles = state.uploadedFiles.map((file) {
      if (file.id == fileId) {
        return file.copyWith(
          progress: progress,
          status: status ?? file.status,
        );
      }
      return file;
    }).toList();

    state = state.copyWith(uploadedFiles: updatedFiles);
  }

  String? getSignatureImage(String id) {
    return state.savedSignatures[id]?.base64Data;
  }

  void deleteSignature(String id) {
    final updatedSignatures =
        Map<String, SignatureEntity>.from(state.savedSignatures)..remove(id);
    state = state.copyWith(savedSignatures: updatedSignatures);
  }

  void removeUploadedFile() {
    print('Before removing file: ${state.uploadedFiles}');

    final List<UploadedSignatureFile> updatedFiles = [];
    // state.uploadedFiles.where((file) => file.id != fileId).toList();

    print('After removing file: $updatedFiles');

    state = state.copyWith(uploadedFiles: updatedFiles);
  }

  //for text signature

  // Add these at the top of your class
  final List<String> fontFamilies = [
    'Kristi',
    'Satisfy',
    'Alex Brush',
    'Dancing Script',
  ];

  void updateTypedSignature(String name) {
    if (state.activeSignature?.type == eSignatureType.typed) {
      final currentFontFamily =
          state.activeSignature?.fontFamily ?? fontFamilies[0];
      // Use the actual name input for the signature
      startTypedSignature(name, currentFontFamily);
    }
  }

  void selectSignatureStyle(
    int index,
    String name,
    Function(String) onSignatureSelected, {
    bool isInitials = false,
  }) {
    // Use appropriate default text based on type
    final textToUse = name.isNotEmpty
        ? name
        : isInitials
            ? 'Your Initials'
            : 'Your Name';

    final fontFamily = fontFamilies[index];

    startTypedSignature(textToUse, fontFamily);
    onSignatureSelected(fontFamily);
  }

  bool isSignatureStyleSelected(String fontFamily) {
    return state.activeSignature?.type == eSignatureType.typed &&
        state.activeSignature?.fontFamily == fontFamily;
  }

  String getDisplayName(String controllerText, {bool isInitials = false}) {
    if (controllerText.isEmpty) {
      return isInitials ? 'Your Initials' : 'Your Name';
    }

    if (isInitials && controllerText.length > 5) {
      // Truncate if initials exceed max length
      return controllerText.substring(0, 5);
    }

    return controllerText;
  }

  // Override applySignature for initials handling
  Future<void> applySignature(BuildContext context,
      Function(String?) onSignatureCreated, bool isBulksign) async {
    try {
      if (state.currentTabIndex == 1) {
        await finalizeDrawnSignature();
      } else if (state.currentTabIndex == 0) {
        await _finalizeTypedSignature();
      }

      final signature = state.activeSignature?.base64Data;
      if (signature != null) {
        if (state.isInitials) {
          // Store initials in state if in initials mode
          storeInitials(signature);
        }
        onSignatureCreated(signature);
        if (!isBulksign) Navigator.pop(context);
      }
    } catch (e) {
      print('Error applying signature/initials: $e');
    }
  }

  Future<void> _finalizeTypedSignature() async {
    if (state.activeSignature?.type != eSignatureType.typed) return;

    try {
      final text = state.activeSignature!.name;
      final fontFamily = state.activeSignature!.fontFamily!;

      // Create a TextPainter with larger font size for better quality
      final textPainter = TextPainter(
        text: TextSpan(
          text: text,
          style: GoogleFonts.getFont(
            fontFamily,
            fontSize: 48, // Larger font size for better quality
            color: Colors.black,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();

      // Create recorder and canvas
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);

      // Create white background
      final paint = Paint()..color = const ui.Color.fromARGB(0, 255, 255, 255);
      canvas.drawRect(
        Rect.fromLTWH(0, 0, textPainter.width + 20, textPainter.height + 20),
        paint,
      );

      // Draw text
      textPainter.paint(canvas, const Offset(10, 10));

      // Convert to image
      final picture = recorder.endRecording();
      final image = await picture.toImage(
        (textPainter.width + 20).ceil(),
        (textPainter.height + 20).ceil(),
      );

      // Get image bytes and convert to base64
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData != null) {
        Uint8List imageBytes = byteData.buffer.asUint8List();
        final fileSizeInKB = imageBytes.length / 1024;

        // If the file is too large, compress it
        if (fileSizeInKB > 200) {
          print(
              'Typed signature size before compression: ${fileSizeInKB.toStringAsFixed(1)}KB');

          // Compress the image to get under 200KB
          imageBytes = await Utils.compressImageDataInMemory(
              imageBytes, 195); // Target slightly under 200KB

          final compressedSizeInKB = imageBytes.length / 1024;
          print(
              'Compressed typed signature size: ${compressedSizeInKB.toStringAsFixed(1)}KB');
        }

        final base64Data = base64Encode(byteData.buffer.asUint8List());

        // Update signature with the processed image
        final updatedSignature = state.activeSignature!.copyWith(
          base64Data: base64Data,
          status: 'ready',
          isComplete: true,
        );

        state = state.copyWith(activeSignature: updatedSignature);
      }
    } catch (e) {
      print('Error finalizing typed signature: $e');
      final errorSignature = state.activeSignature!.copyWith(status: 'error');
      state = state.copyWith(activeSignature: errorSignature);
    }
  }

  //location to be fixed

  Future<void> getLocation() async {
    if (!_mounted) return;
    // startLoading();
    try {
      final geoLocation = await _locationService.getLocation();
      print(geoLocation);
      if (!_mounted) return;
      _safeSetState((state) => state.copyWith(location: geoLocation));
      print(state.location);
    } catch (e) {
      print('Failed to get geolocation: $e');
      if (_mounted) {
        _notificationService.showErrorSnackBar(e.toString());
      }
    } finally {
      if (_mounted) {
        // stopLoading();
      }
    }
  }

  updateSignatureType(SignatureType type) {
    state = state.copyWith(signatureType: type);
  }

  Future<void> sendOtp(WidgetRef ref, FlowType flowType,
      BulkeSignMySignatureResponseEntity? entity) async {
    if (!_mounted) return;

    String? transactionNumber = flowType == FlowType.initiationFlow
        ? ref
            .read(globalEnvelopeProvider)
            .onlineFlexiFormResponse!
            .transactionNumber
        : flowType == FlowType.signingFlow
            ? ref
                .read(documentSigningPageProvider)
                .esignResponseEntity!
                .transactionNumber
            : flowType == FlowType.templateFlow
                ? ref
                    .read(templatePageProvider)
                    .onlineFlexiFormResponse!
                    .transactionNumber
                : entity!.response!.transactionNumber;

    String resonseCode = flowType == FlowType.initiationFlow
        ? ref
                .read(globalEnvelopeProvider)
                .onlineFlexiFormResponse!
                .responseCode ??
            ''
        : flowType == FlowType.signingFlow
            ? ref
                    .read(documentSigningPageProvider)
                    .esignResponseEntity!
                    .responseCode ??
                ''
            : flowType == FlowType.templateFlow
                ? ref
                        .read(templatePageProvider)
                        .onlineFlexiFormResponse!
                        .responseCode ??
                    ''
                : entity!.response!.responseCode;

    startLoading();
    try {
      final response = await _sendOtpUsecase(
        state.v3SignerId,
        transactionNumber ?? '',
        resonseCode,
      );

      if (!_mounted) return;

      if (response.isSuccess) {
        _safeSetState((state) =>
            state.copyWith(v3IsOtpSent: true, v3OtpResponse: response));
        _notificationService.showSuccessSnackBar(
          'OTP has been successfully sent',
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        );
      } else {
        _notificationService.showErrorSnackBar(
          'Failed to send OTP. Please try again later.',
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        );
      }
    } on CustomException catch (e) {
      if (!_mounted) return;

      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      if (!_mounted) return;
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      if (_mounted) {
        stopLoading();
      }
    }
  }

  resendOtp(WidgetRef ref, FlowType flowType) async {
    state = state.copyWith(isLoading: true);

    final transactionNumber = flowType == FlowType.initiationFlow
        ? ref
                .read(globalEnvelopeProvider)
                .esignResponseEntity!
                .transactionNumber ??
            ''
        : flowType == FlowType.templateFlow
            ? ref
                    .read(templatePageProvider)
                    .onlineFlexiFormResponse!
                    .transactionNumber ??
                ''
            : flowType == FlowType.signingFlow
                ? ref
                        .read(documentSigningPageProvider)
                        .esignResponseEntity!
                        .transactionNumber ??
                    ''
                : '';

    final resonseCode = flowType == FlowType.initiationFlow
        ? ref.read(globalEnvelopeProvider).esignResponseEntity!.responseCode ??
            ''
        : flowType == FlowType.templateFlow
            ? ref
                    .read(templatePageProvider)
                    .onlineFlexiFormResponse!
                    .responseCode ??
                ''
            : flowType == FlowType.signingFlow
                ? ref
                        .read(documentSigningPageProvider)
                        .esignResponseEntity!
                        .responseCode ??
                    ''
                : '';

    try {
      final response = await _sendOtpUsecase(
        state.v3SignerId,
        transactionNumber,
        resonseCode,
      );

      if (response.isSuccess) {
        state = state.copyWith(v3IsOtpResent: true);
        _notificationService.showSuccessSnackBar(
          'OTP has been successfully resent',
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        );
      } else {
        _notificationService.showErrorSnackBar(
          'Failed to resend OTP. Please try again later.',
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        );
      }
    } on CustomException catch (e) {
      _notificationService.showErrorSnackBar(
        e.message,
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 80),
      );
    } catch (e) {
      _notificationService.showErrorSnackBar(
        e.toString(),
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 80),
      );
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  performEsignV3(BuildContext context, WidgetRef ref, FlowType flowType) async {
    state = state.copyWith(isLoading: true);
    final envelopeState = ref.watch(globalEnvelopeProvider);
    final signatureState = ref.watch(signatureProvider);
    final templatePageState = ref.watch(templatePageProvider);

    late String? responseCode;
    late String? transactionNumber;
    late int? workflowId;

    if (flowType == FlowType.initiationFlow) {
      responseCode = envelopeState.onlineFlexiFormResponse!.responseCode;
      transactionNumber =
          envelopeState.onlineFlexiFormResponse!.transactionNumber;
      workflowId = envelopeState.onlineFlexiFormResponse!.workflowId;
    } else if (flowType == FlowType.templateFlow) {
      responseCode = templatePageState.onlineFlexiFormResponse!.responseCode;
      transactionNumber =
          templatePageState.onlineFlexiFormResponse!.transactionNumber;
      workflowId = templatePageState.onlineFlexiFormResponse!.workflowId;
    }

    try {
      //only for createEnvelope FLow NOW, later update the template flow with flowtype
      PerformEsignV3Dto performEsignV3Dto = PerformEsignV3Dto(
        eSignParams: ESignParamsDto(
          authId: signatureState.v3OtpResponse?.authId ?? '',
          esignVersion: 3,
          nonce: signatureState.v3OtpResponse?.nonce ?? '',
          otp: signatureState.v3Otp ?? '1234',
          otpType: 'S',
          pin: signatureState.v3Pin,
          responseCode: responseCode ?? '',
          signerId: signatureState.v3SignerId,
          transactionNumber: transactionNumber ?? '',
        ),
        workflowId: workflowId ?? 0,
      );

      final isSuccess = await _performEsignV3Usecase.call(performEsignV3Dto);

      if (!mounted) {
        _notificationService.showErrorSnackBar("not mounted");
      }

      if (isSuccess) {
        openCustomBottomSheet(
          context: context,
          enableSwipeDownToClose: false,
          enableTapToClose: false,
          child: const EnvelopeInitiationConfirmBottomsheet(
            initiationType: InitiationType.signing,
          ),
        );

        ref.read(signatureProvider.notifier).reset();
        ref.read(globalEnvelopeProvider.notifier).reset();
        ref.read(docInitiationPageProvider.notifier).reset();
        ref.read(signatureProvider.notifier).reset();
        ref.read(userSignatureProvider.notifier).reset();
        ref.read(templatePageProvider.notifier).reset();
        reset();
      } else {
        _notificationService
            .showErrorSnackBar('Failed to sign envelope using V3');
      }
    } on CustomException catch (e) {
      print('CustomError initiating envelope: $e');
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      print('Error initiating envelope: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  verifyOtp(
      WidgetRef ref,
      BuildContext context,
      FlowType flowType,
      bool isBulkSign,
      List<Map<String, dynamic>>? workflowDetails,
      BulkeSignMySignatureResponseEntity? envelope_data_entity) async {
    state = state.copyWith(isLoading: true);
    try {
      // final response = await _validateOtpUsecase(state.v3Otp ?? '');
      // if (response) {
      state = state.copyWith(v3IsOtpVerified: true, v3Otp: state.v3Otp);
      // ref.read(globalEnvelopeProvider.notifier).resetFlexiEsign();

      flowType == FlowType.initiationFlow
          ? null
          : ref
              .read(documentSigningPageProvider.notifier)
              .updateSignatureStatus(SigningStatus.signed);
      if (!isBulkSign) {
        context.pop();
        _notificationService.showSuccessSnackBar(
          'OTP has been successfully verified',
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        );
      } else {
        openCustomBottomSheet(
            context: context,
            child: BulkSignConfirmWidget(
              otp: state.v3Otp,
              signerId: state.v3SignerId,
              pin: state.v3Pin,
              v3OtpResponse: state.v3OtpResponse,
              signatureImage: "",
              bulkWorkFlowDetails: workflowDetails!,
              entity: envelope_data_entity,
              iseSignV3: true,
            ));
      }
    } on CustomException catch (e) {
      _notificationService.showErrorSnackBar(
        e.message,
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 80),
      );
    } catch (e) {
      _notificationService.showErrorSnackBar(
        e.toString(),
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 80),
      );
    } finally {
      state = state.copyWith(isLoading: false);
      // ref.read(documentPreviewPageProvider.notifier).stopLoader();
    }
  }

  void updatelocation(String location) {
    state = state.copyWith(location: location);
  }

  void updateSigningReason(String reason) {
    state = state.copyWith(signingReason: reason);
  }

  // Add this method if you need to reset the reason
  void resetSigningReason() {
    state = state.copyWith(signingReason: 'I approve this document');
  }

  // Add this method if you need to validate the reason
  bool isValidSigningReason() {
    return state.signingReason.isNotEmpty &&
        state.location.isNotEmpty &&
        state.location.isNotEmpty;
  }

  void addV3Badge() {
    state = state.copyWith(v3BadgeAdded: true);
  }

  void addV2Badge() {
    state = state.copyWith(v2BadgeAdded: true);
  }

  void toggleShowVisualAppearence() {
    state = state.copyWith(showVisualAppearence: !state.showVisualAppearence);
  }

  void removeV3Badge() {
    state = state.copyWith(v3BadgeAdded: false);
  }

  void updateV3Agreed(bool agreed) {
    state = state.copyWith(v3Agreed: agreed);
  }

  void updateV3Pin(String pin) {
    state = state.copyWith(v3Pin: pin);
  }

  void updateV3Otp(String otp) {
    state = state.copyWith(v3Otp: otp);
  }

  void updateV3SignerId(String signerId) {
    state = state.copyWith(v3SignerId: signerId);
  }

  bool isV3DetailsValid() {
    if (state.v3IsOtpSent) {
      return state.v3Otp != null &&
          state.v3Otp!.isNotEmpty &&
          state.v3Agreed &&
          state.v3Pin.isNotEmpty;
    } else {
      return state.v3SignerId.isNotEmpty;
    }
  }

  //draw signature implementation

  Future<void> finalizeDrawnSignature() async {
    if (state.activeSignature?.type != eSignatureType.drawn) return;
    if (state.activeSignature!.points.isEmpty) return;

    try {
      // Find the bounds of the signature
      double minX = double.infinity;
      double minY = double.infinity;
      double maxX = -double.infinity;
      double maxY = -double.infinity;

      for (final line in state.activeSignature!.points) {
        for (final point in line) {
          minX = min(minX, point.dx);
          minY = min(minY, point.dy);
          maxX = max(maxX, point.dx);
          maxY = max(maxY, point.dy);
        }
      }

      // Add padding
      const double padding = 20;
      final width = maxX - minX + (padding * 2);
      final height = maxY - minY + (padding * 2);

      // Create recorder and canvas
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);

      // Translate canvas to fit the signature
      canvas.translate(-minX + padding, -minY + padding);

      // Create transparent background
      final bgPaint = Paint()..color = Colors.transparent;
      canvas.drawRect(
        Rect.fromLTWH(minX - padding, minY - padding, width, height),
        bgPaint,
      );

      // Draw signature
      final paint = Paint()
        ..color = state.activeSignature!.color ?? Colors.black
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      for (final line in state.activeSignature!.points) {
        if (line.length < 2) continue;
        for (int i = 0; i < line.length - 1; i++) {
          canvas.drawLine(line[i], line[i + 1], paint);
        }
      }

      // Convert to image
      final picture = recorder.endRecording();
      final image = await picture.toImage(width.ceil(), height.ceil());

      // Convert to PNG with transparency
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

      if (byteData != null) {
        Uint8List imageBytes = byteData.buffer.asUint8List();
        final fileSizeInKB = imageBytes.length / 1024;

        // If the file is too large, compress it
        if (fileSizeInKB > 200) {
          print(
              'Drawn signature size before compression: ${fileSizeInKB.toStringAsFixed(1)}KB');

          // Compress the image to get under 200KB
          imageBytes = await Utils.compressImageDataInMemory(
              imageBytes, 195); // Target slightly under 200KB

          final compressedSizeInKB = imageBytes.length / 1024;
          print(
              'Compressed drawn signature size: ${compressedSizeInKB.toStringAsFixed(1)}KB');

          if (compressedSizeInKB > 200) {
            _notificationService.showInfoSnackBar(
                'Signature was compressed to optimize file size');
          }
        }

        final base64Data = base64Encode(byteData.buffer.asUint8List());

        final updatedSignature = state.activeSignature!.copyWith(
          base64Data: base64Data,
          status: 'ready',
          isComplete: true,
          size: Size(width, height),
        );

        state = state.copyWith(activeSignature: updatedSignature);
      }
    } catch (e) {
      print('Error finalizing drawn signature: $e');
      final errorSignature = state.activeSignature!.copyWith(status: 'error');
      state = state.copyWith(activeSignature: errorSignature);
    }
  }

  // Update startDrawSignature to properly initialize
  void startDrawSignature(String name) {
    final newSignature = SignatureEntity(
      id: 'signature_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      type: eSignatureType.drawn,
      color: Colors.black,
      points: const [],
      isComplete: false,
      status: 'creating',
    );
    state = state.copyWith(activeSignature: newSignature);
  }

  // Update addSignatureStroke to properly track points
  void addSignatureStroke(List<Offset> points) {
    if (state.activeSignature?.type != eSignatureType.drawn) return;

    final updatedSignature = state.activeSignature!.copyWith(
      points: [...state.activeSignature!.points, points],
      status: points.isEmpty ? 'creating' : 'ready',
      isComplete: points.isNotEmpty,
    );
    state = state.copyWith(activeSignature: updatedSignature);
  }

  // Update color selection for drawn signatures
  void updateDrawingColor(Color color) {
    if (state.activeSignature?.type != eSignatureType.drawn) return;

    final updatedSignature = state.activeSignature!.copyWith(color: color);
    state = state.copyWith(activeSignature: updatedSignature);
  }

  void setIsInitials(bool isInitials) {
    _safeSetState((state) => state.copyWith(
          isInitials: isInitials,
          currentTabIndex: 0, // Reset to first tab
          activeSignature: null, // Clear any active signature
        ));
  }

  // Method to store initials
  void storeInitials(String base64) {
    _safeSetState((state) => state.copyWith(userInitials: base64));
  }

  // Method to get stored initials
  String? getInitials() {
    return state.userInitials;
  }

  // Method to clear initials
  void clearInitials() {
    _safeSetState((state) => state.copyWith(userInitials: null));
  }

  // Method to start new initials
  void startInitials(String name) {
    setIsInitials(true);
    if (state.currentTabIndex == 1) {
      startDrawSignature(name.isNotEmpty ? name : 'Initials');
    } else {
      startTypedSignature(name, 'Kristi');
    }
  }

  void updateTypedInitials(String initials) {
    if (state.activeSignature?.type == eSignatureType.typed) {
      final currentFontFamily =
          state.activeSignature?.fontFamily ?? fontFamilies[0];
      // Use the actual initials input
      startTypedSignature(initials, currentFontFamily);
    }
  }

  void updateSelectedMySignature(String selectedSignature) {
    // Update the selected signature
    state = state.copyWith(selectedMySignature: selectedSignature);

    // Now also update the active signature to the selected signature
    final signatureEntity = SignatureEntity(
      id: 'signature_${DateTime.now().millisecondsSinceEpoch}', // Unique ID for the signature
      name:
          selectedSignature, // The name or base64 string of the selected signature
      type: eSignatureType.mySignatures, // This is a "My Signatures" type
      base64Data:
          selectedSignature, // Assuming selectedSignature is base64 data
      status: 'ready', // Mark it as ready
      isComplete: true, // Mark the signature as complete
    );

    // Update the active signature in the state
    state = state.copyWith(activeSignature: signatureEntity);
  }
}
