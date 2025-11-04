import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/add_signature_entity.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/v3_otp_response_entity.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/hsm_certificate_entity.dart';

class SignatureState {
  final SignatureEntity? activeSignature;
  final Map<String, SignatureEntity> savedSignatures;
  final List<UploadedSignatureFile> uploadedFiles;
  final int currentTabIndex;
  final SignatureType signatureType;
  final bool isLoading;
  final bool isInitials;
  final String? userInitials;
  final List<String> mySignatures;
  final String? selectedMySignature;

  final bool v3IsOtpSent;
  final bool v3IsOtpResent;
  final bool v3IsOtpVerified;
  final bool v3BadgeAdded;

  final bool v3Agreed;
  final String v3Pin;
  final String? v3Otp;
  final String v3SignerId;

  final bool v2IsVerified;
  final String signingReason;
  final String location;
  final bool v2BadgeAdded;
  final V3OtpResponseEntity? v3OtpResponse;
  final List<HsmCertificateEntity>? hsmCertificates;
  final HsmCertificateEntity? selectedHsmCertificate;
  final int? selectedHsmCertificateId;
  final String? selectedHsmCertificatePin;
  final bool showVisualAppearence;

  SignatureState({
    this.activeSignature,
    this.savedSignatures = const {},
    this.uploadedFiles = const [],
    this.currentTabIndex = 0,
    this.signatureType = SignatureType.eSignature,
    this.isInitials = false,
    this.userInitials,
    this.v3IsOtpSent = false,
    this.v3IsOtpResent = false,
    this.v3IsOtpVerified = false,
    this.signingReason = '',
    this.v3BadgeAdded = false,
    this.v3Agreed = false,
    this.v3Pin = '',
    this.v3Otp,
    this.v3SignerId = '',
    this.v2IsVerified = false,
    this.location = '',
    this.v2BadgeAdded = false,
    this.isLoading = false,
    this.v3OtpResponse,
    this.hsmCertificates,
    this.selectedHsmCertificate,
    this.selectedHsmCertificatePin,
    this.selectedHsmCertificateId,
    this.showVisualAppearence = false,
    this.mySignatures = const [],
    this.selectedMySignature,
  });

  SignatureState copyWith({
    SignatureEntity? activeSignature,
    Map<String, SignatureEntity>? savedSignatures,
    List<UploadedSignatureFile>? uploadedFiles,
    int? currentTabIndex,
    SignatureType? signatureType,
    bool? isInitials,
    String? userInitials,
    bool? v3IsOtpSent,
    bool? v3IsOtpResent,
    bool? v3IsOtpVerified,
    String? signingReason,
    bool? v3BadgeAdded,
    bool? v3Agreed,
    String? v3Pin,
    String? v3Otp,
    String? v3SignerId,
    bool? v2IsVerified,
    String? location,
    bool? v2BadgeAdded,
    bool? isLoading,
    V3OtpResponseEntity? v3OtpResponse,
    List<HsmCertificateEntity>? hsmCertificates,
    HsmCertificateEntity? selectedHsmCertificate,
    String? selectedHsmCertificatePin,
    int? selectedHsmCertificateId,
    bool? showVisualAppearence,
    List<String>? mySignatures,
    String? selectedMySignature,
  }) {
    return SignatureState(
      activeSignature: activeSignature ?? this.activeSignature,
      savedSignatures: savedSignatures ?? this.savedSignatures,
      uploadedFiles: uploadedFiles ?? this.uploadedFiles,
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      signatureType: signatureType ?? this.signatureType,
      isInitials: isInitials ?? this.isInitials,
      userInitials: userInitials ?? this.userInitials,
      v3IsOtpSent: v3IsOtpSent ?? this.v3IsOtpSent,
      v3IsOtpResent: v3IsOtpResent ?? this.v3IsOtpResent,
      v3IsOtpVerified: v3IsOtpVerified ?? this.v3IsOtpVerified,
      signingReason: signingReason ?? this.signingReason,
      v3BadgeAdded: v3BadgeAdded ?? this.v3BadgeAdded,
      v3Agreed: v3Agreed ?? this.v3Agreed,
      v3Pin: v3Pin ?? this.v3Pin,
      v3Otp: v3Otp ?? this.v3Otp,
      v3SignerId: v3SignerId ?? this.v3SignerId,
      v2IsVerified: v2IsVerified ?? this.v2IsVerified,
      location: location ?? this.location,
      v2BadgeAdded: v2BadgeAdded ?? this.v2BadgeAdded,
      isLoading: isLoading ?? this.isLoading,
      v3OtpResponse: v3OtpResponse ?? this.v3OtpResponse,
      hsmCertificates: hsmCertificates ?? this.hsmCertificates,
      selectedHsmCertificate:
          selectedHsmCertificate ?? this.selectedHsmCertificate,
      selectedHsmCertificatePin:
          selectedHsmCertificatePin ?? this.selectedHsmCertificatePin,
      selectedHsmCertificateId:
          selectedHsmCertificateId ?? this.selectedHsmCertificateId,
      showVisualAppearence: showVisualAppearence ?? this.showVisualAppearence,
      mySignatures: mySignatures ?? this.mySignatures,
      selectedMySignature: selectedMySignature ?? this.selectedMySignature,
    );
  }

  @override
  String toString() {
    return 'SignatureState(activeSignature: $activeSignature, savedSignatures: $savedSignatures, uploadedFiles: $uploadedFiles, currentTabIndex: $currentTabIndex, signatureType: $signatureType, isInitials: $isInitials, userInitials: $userInitials, v3IsOtpSent: $v3IsOtpSent, v3IsOtpVerified: $v3IsOtpVerified, location: $location, v3BadgeAdded: $v3BadgeAdded, v3Agreed: $v3Agreed, v3Pin: $v3Pin, v3Otp: $v3Otp, v3SignerId: $v3SignerId, v2IsVerified: $v2IsVerified, v2BadgeAdded: $v2BadgeAdded,   selectedHsmCertificate: $selectedHsmCertificate, selectedHsmCertificatePin: $selectedHsmCertificatePin,   selectedHsmCertificateId: $selectedHsmCertificateId)';
  }
}
