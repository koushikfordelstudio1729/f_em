import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/usecases/get_sign_status_for_v2_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/merge_documents_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/set_e_signature_pin_usecase.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/bulk_esign_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/viewmodels/signing_document_preview_page_state.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/viewmodels/signing_document_preview_page_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/components/envelope/domain/usecases/ValidateOTPForeSignatureUsecase.dart';
import '../../../../commons/components/envelope/domain/usecases/forgot_e_signature_pin_usecase.dart';

final documentPreviewPageProvider = StateNotifierProvider<
    SigningDocumentPreviewPageViewmodel,
    SigningDocumentPreviewPageState>((ref) {
  // ref.listen(providerStateProvider, (_, __) {});

  return SigningDocumentPreviewPageViewmodel(
    ref,
    // ref.read(globalEnvelopeProvider.notifier),
    ref.read(notificationServiceProvider), ref.read(bulkesignProvider),
    ref.read(getsignStatusForV2UsecaseProvider),
    ref.read(mergeDocumentUsecaseProvider),
    ref.read(setESignaturePinUsecaseProvider),
    ref.read(forgotPinUsecaseProvider),
    ref.read(validateOtpForSignatureUsecaseProvider),
  );
})
  ..registerProvider();

final getsignStatusForV2UsecaseProvider =
    Provider<GetSignStatusForV2Usecase>((ref) {
  return GetSignStatusForV2Usecase(ref.read(addSignatureRepositoryProvider));
});

final mergeDocumentUsecaseProvider = Provider<MergeDocumentsUseCase>((ref) {
  return MergeDocumentsUseCase(ref.read(envelopeRepositoryProvider));
});

final forgotPinUsecaseProvider = Provider<ForgotESignaturePinUsecase>((ref) {
  return ForgotESignaturePinUsecase(ref.read(envelopeRepositoryProvider));
});

final validateOtpForSignatureUsecaseProvider =
    Provider<Validateotpforesignatureusecase>((ref) {
  return Validateotpforesignatureusecase(ref.read(envelopeRepositoryProvider));
});

final setESignaturePinUsecaseProvider =
    Provider<SetESignaturePinUsecase>((ref) {
  return SetESignaturePinUsecase(ref.read(envelopeRepositoryProvider));
});
