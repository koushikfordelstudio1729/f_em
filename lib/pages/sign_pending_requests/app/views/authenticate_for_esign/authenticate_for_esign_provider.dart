import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/authenticate_for_esign/authenticate_for_esign_state.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/authenticate_for_esign/authenticate_for_esign_viewmodel.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/domain/usecases/get_signed_document_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getSignedDocumentUsecaseProvider = Provider<GetSignedDocumentUsecase>((ref) {
  // Replace with the actual way to obtain GetSignedDocumentUsecase, e.g.:
  return GetSignedDocumentUsecase(
    // ref.read(signedDocumentRepositoryProvider),
  );
});

final authenticateForEsignProvider = StateNotifierProvider<
    AuthenticateForEsignViewmodel, AuthenticateForEsignState>((ref) {
  return AuthenticateForEsignViewmodel(
    ref, 
    ref.read(navigationServiceProvider),
    ref.read(getSignedDocumentUsecaseProvider),
    );
})..registerProvider();