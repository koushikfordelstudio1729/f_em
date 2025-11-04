import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/viewmodels/kyc_application_state.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/viewmodels/kyc_application_viewmodel.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/data/datasources/kyc_application_datasource.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/data/repositories/kyc_application_repository_impl.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/usecases/verify_esign_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final kycApplicationDatasourceProvider = Provider((ref) {
  final errorHandler = ref.read(errorHandlerProvider);
  final dioClient = ref.read(dioClientProvider);
  return KycApplicationDatasource(dioClient, errorHandler);
});
final kycApplicationRepositoryProvider = Provider((ref) {
  return KycApplicationRepositoryImpl(
      ref.read(kycApplicationDatasourceProvider));
});

final getVerifyESignUseCase = Provider((ref) {
  return GetVerifyESignUseCase(ref.read(kycApplicationRepositoryProvider));
});

final kycApplicationViewmodelProvider =
    StateNotifierProvider<KycApplicationViewmodel, KycApplicationState>((ref) {
  final getVerifyESignUseCaseProvider = ref.read(getVerifyESignUseCase);
  return KycApplicationViewmodel(getVerifyESignUseCaseProvider);
});
