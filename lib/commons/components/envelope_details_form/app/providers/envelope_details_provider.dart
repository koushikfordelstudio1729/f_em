import 'package:em_signer_flutter/commons/components/envelope_details_form/data/datasources/envelope_details_datasource.dart';
import 'package:em_signer_flutter/commons/components/envelope_details_form/data/repositories/envelope_details_form_repository_impl.dart';
import 'package:em_signer_flutter/commons/components/envelope_details_form/domain/usecases/check_reference_no_exists_usecase.dart';
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final checkReferenceNumberUsecaseProvider =
    Provider<CheckReferenceNoExistsUsecase>((ref) {
  return CheckReferenceNoExistsUsecase(
      ref.read(envelopeDetailsFormRepositoryProvider));
});

final envelopeDetailsFormRepositoryProvider =
    Provider<EnvelopeDetailsFormRepositoryImpl>((ref) {
  return EnvelopeDetailsFormRepositoryImpl(
      ref.watch(envelopeDetailsDatasourceProvider));
});

final envelopeDetailsDatasourceProvider =
    Provider<EnvelopeDetailsDatasource>((ref) {
  final errorHandler = ref.read(errorHandlerProvider);
  final dioClient = ref.read(dioClientProvider);
  return EnvelopeDetailsDatasource(dioClient, errorHandler);
});
