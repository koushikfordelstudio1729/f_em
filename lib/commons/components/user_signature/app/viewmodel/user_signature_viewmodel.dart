import 'package:em_signer_flutter/commons/components/user_signature/app/viewmodel/user_signature_state.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserSignatureViewModel extends StateNotifier<UserSignatureState>
    with ResettableNotifier<UserSignatureState> {
  UserSignatureViewModel() : super(UserSignatureState());

  @override
  reset() {
    state = UserSignatureState();
  }

  // Add a signature
  void addSignature(String base64Signature) {
    final updatedSignatures = [...state.base64Signatures, base64Signature];
    state = state.copyWith(base64Signatures: updatedSignatures);
  }

  // // Remove a signature by index
  // void removeSignature(int index) {
  //   if (index < 0 || index >= state.base64Signatures.length) return;
  //   final updatedSignatures = List<String>.from(state.base64Signatures)
  //     ..removeAt(index);
  //   state = state.copyWith(base64Signatures: updatedSignatures);
  // }
  void setVersionToESignature() {
    state =
        state.copyWith(version: SignatureType.eSignature, v2OrV3Enabled: false);
  }

  void setVersionToV2() {
    state = state.copyWith(version: SignatureType.v2, v2OrV3Enabled: true);
  }

  void setVersionToV3() {
    state = state.copyWith(version: SignatureType.v3, v2OrV3Enabled: true);
  }
}
