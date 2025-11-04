import 'package:em_signer_flutter/commons/components/add_signature/app/viewmodel/add_signature_state.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/viewmodel/add_signature_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/add_signature/data/datasources/add_signature_datasource.dart';
import 'package:em_signer_flutter/commons/components/add_signature/data/repositories/add_signature_repository_impl.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/repositories/add_signature_repository.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/usecases/get_my_signature_usecase.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/usecases/send_otp_usecase.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/usecases/perform_esign_v3_usecase.dart';
import 'package:em_signer_flutter/commons/domain/usecases/get_hsm_certificate_list_usecase.dart';
import 'package:em_signer_flutter/commons/domain/usecases/set_hsm_certificate_pin_usecase.dart';
import 'package:em_signer_flutter/commons/domain/usecases/validate_hsm_certificate_pin_usecase.dart';
import 'package:em_signer_flutter/commons/presenters/providers/data_repository_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/location_providers.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Define the provider for the signature functionality
final signatureProvider =
    StateNotifierProvider<SignatureViewModel, SignatureState>((ref) {
  // ref.listen(providerStateProvider, (_, __) {});

  return SignatureViewModel(
      ref.read(notificationServiceProvider),
      ref.read(locationServiceProvider),
      // ref.read(validateOtpUsecaseProvider),
      ref.read(sendOtpUsecaseProvider),
      ref.read(getHsmCertificateListUsecaseProvider),
      ref.read(validateCertificatePinUsecaseProvider),
      ref.read(setCertificatePinUsecaseProvider),
      ref,
      ref.read(performEsignV3UsecaseProvider),
      ref.read(getMySignatureUsecaseProvider));
})
      ..registerProvider();

final getMySignatureUsecaseProvider = Provider<GetMySignatureUsecase>((ref) {
  return GetMySignatureUsecase(ref.read(addSignatureRepositoryProvider));
});

final performEsignV3UsecaseProvider = Provider<PerformEsignV3Usecase>((ref) {
  return PerformEsignV3Usecase(ref.read(addSignatureRepositoryProvider));
});

final getHsmCertificateListUsecaseProvider =
    Provider<GetHsmCertificateListUsecase>((ref) {
  return GetHsmCertificateListUsecase(
      ref.read(centralizedDataRepositoryProvider));
});

final validateCertificatePinUsecaseProvider =
    Provider<ValidateHsmCertificatePinUsecase>((ref) {
  return ValidateHsmCertificatePinUsecase(
      ref.read(centralizedDataRepositoryProvider));
});

final setCertificatePinUsecaseProvider =
    Provider<SetHsmCertificatePinUsecase>((ref) {
  return SetHsmCertificatePinUsecase(
      ref.read(centralizedDataRepositoryProvider));
});

final sendOtpUsecaseProvider = Provider<SendOtpUsecase>((ref) {
  return SendOtpUsecase(ref.read(addSignatureRepositoryProvider));
});

final addSignatureRepositoryProvider = Provider<AddSignatureRepository>((ref) {
  return AddSignatureRepositoryImpl(ref.read(addSignatureDatasourceProvider));
});

final addSignatureDatasourceProvider = Provider<AddSignatureDatasource>((ref) {
  return AddSignatureDatasource(
    ref.read(dioClientProvider),
    ref.read(errorHandlerProvider),
  );
});
