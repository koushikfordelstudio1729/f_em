import 'package:em_signer_flutter/commons/constants/enums.dart';

class UserSignatureState {
  final List<String> base64Signatures;
  final SignatureType version;
  final bool v2OrV3Enabled;

  UserSignatureState({
    this.base64Signatures = const [],
    this.version = SignatureType.eSignature,
    this.v2OrV3Enabled = false,
  });

  UserSignatureState copyWith({
    List<String>? base64Signatures,
    SignatureType? version,
    bool? v2OrV3Enabled,
  }) {
    return UserSignatureState(
      base64Signatures: base64Signatures ?? this.base64Signatures,
      version: version ?? this.version,
      v2OrV3Enabled: v2OrV3Enabled ?? this.v2OrV3Enabled,
    );
  }

  @override
  String toString() =>
      'UserSignatureState(base64Signatures: $base64Signatures, version: $version, v2OrV3Enabled: $v2OrV3Enabled)';
}
