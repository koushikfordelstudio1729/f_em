import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/download_certificate/download_certificate_viewmodel.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/data/datasources/certificate_datasource.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/data/repositories/certificate_repository_impl.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/usecases/download_certificate_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'download_certificate_state.dart';

final certificateDataSourceProvider = Provider((ref) {
  final errorHandler = ref.read(errorHandlerProvider);
  final dioClient = ref.read(dioClientProvider);
  return CertificateRemoteDataSource(dioClient, errorHandler);
});

final certificateRepositoryProvider = Provider((ref) {
  return CertificateRepositoryImpl(
     ref.read(certificateDataSourceProvider),
  );
});

final downloadCertificateUseCaseProvider = Provider((ref) {
  return DownloadCertificateUseCase(
    repository: ref.read(certificateRepositoryProvider),
  );
});

final getCertificateUseCaseProvider = Provider((ref) {
  return GetCertificateUseCase(
    repository: ref.read(certificateRepositoryProvider),
  );
});

final forgotPasswordUseCaseProvider = Provider((ref) {
  return ForgotPasswordUseCase(
    repository: ref.read(certificateRepositoryProvider),
  );
});

final navigationProvider = Provider((ref) {
  return ref.watch(navigationServiceProvider);
});

final downloadCertificateViewmodelProvider = StateNotifierProvider<
    DownloadCertificateViewmodel, DownloadCertificateState>(
  (ref) {
    final downloadUseCase = ref.read(downloadCertificateUseCaseProvider);
    final getCertificateUseCase = ref.read(getCertificateUseCaseProvider);
    final forgotPasswordUseCase = ref.read(forgotPasswordUseCaseProvider);
    final navigationService = ref.read(navigationProvider);

    return DownloadCertificateViewmodel(
      downloadUseCase,
      getCertificateUseCase,
      forgotPasswordUseCase,
      navigationService,
    );
  },
);
