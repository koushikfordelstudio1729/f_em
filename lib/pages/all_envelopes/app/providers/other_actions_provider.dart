import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/other_actions_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/other_actions_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/share_enevelope_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/share_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/datasources/other_actions_data_source.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/repositories/other_actions_repository_impl.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/decline_envelope_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/delete_attachment_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/delete_envelope_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_all_attachments_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_certificate_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_customstatus_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_documentids_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_envelope_details_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_remarks_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_validation_report_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/mark_as_inactive_document_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/mark_as_inactive_envelope_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/post_attachment_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/recall_envelope_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/send_reminder_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/share_enevelope_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/update_status_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/presenters/providers/error_handler_provider.dart';

final otherActionsDataSourceProvider = Provider<OtherActionsDataSource>((ref) {
  return OtherActionsDataSource(
      ref.read(dioClientProvider), ref.read(errorHandlerProvider));
});

final getAllAttachmentsRepositoryProvider = Provider((ref){
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});
final declineEnvelopeRepositoryProvider = Provider((ref){
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});
final deleteAtatchmentRepositoryProvider = Provider((ref){
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});

final postAttachmentRepositoryProvider = Provider((ref){
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});

final recalledDataRepositoryProvider = Provider((ref) {
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});
final getDocumentIdsRepoProvider = Provider((ref) {
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});

final validationRespositoryProvider = Provider((ref) {
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});

final certificateRepositoryProvider = Provider((ref){
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});

final markasInactiveRepositoryProvider = Provider((ref) {
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});
final markasInactiveDocumentRespositoryProvider = Provider((ref) {
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});
final sendReminderRepositoryProvider = Provider((ref) {
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});
final shareEnvelopeRepositoryProvider = Provider((ref) {
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});
final remarksRepositoryProvider = Provider((ref) {
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});
final deleteEnvelopeRespositoryProvider = Provider((ref){
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});
final customStatusesRepositoryProvider = Provider((ref){
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});
final saveStatusRespositoryProvider = Provider((ref){
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});
final enevelopeDetailsRepositoryProvider = Provider((ref){
  return OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider));
});


final recalledProvider = Provider((ref) {
  final _repository = ref.read(recalledDataRepositoryProvider);
  return RecallEnvelopeUsecase(_repository);
});
final declineProvider = Provider((ref){
  final _repository = ref.read(declineEnvelopeRepositoryProvider);
  return DeclineEnvelopeUsecase(_repository);
});
final postAttachmentProvider = Provider((ref){
    final _repository = ref.read(postAttachmentRepositoryProvider);
    return PostAttachmentUsecase(_repository);
});
final deleteAttachmentProvider = Provider((ref){
    final _repository = ref.read(deleteAtatchmentRepositoryProvider);
    return DeleteAttachmentUsecase(_repository);
});

final attachmentsProvider = Provider((ref){
  final _repository = ref.read(getAllAttachmentsRepositoryProvider);
  return GetAllAttachmentsUsecase(_repository);
});

final customstatusesprovider = Provider((ref){
  final _repository = ref.read(customStatusesRepositoryProvider);
  return GetCustomstatusUsecase(_repository);
});
final savestatusProvider = Provider((ref){
  final _repository = ref.read(saveStatusRespositoryProvider);
  return UpdateStatusUsecase(_repository);
});

final documentIdsProvider = Provider((ref) {
  final _repository = ref.read(getDocumentIdsRepoProvider);
  return GetDocumentidsUsecase(_repository);
});
final remarksProvider = Provider((ref) {
  final _repository = ref.read(remarksRepositoryProvider);
  return GetRemarksSummaryUsecase(_repository);
});
final inactiveProvider = Provider((ref) {
  final _repository = ref.read(markasInactiveRepositoryProvider);
  return MarkAsInactiveEnvelopeUsecase(_repository);
});
final certificateProvider = Provider((ref){
  final _repository = ref.read(certificateRepositoryProvider);
  return GetCertificateUsecase(_repository);
});
final sendReminderProvider = Provider((ref) {
  final _repository = ref.read(sendReminderRepositoryProvider);
  return SendReminderUsecase(_repository);
});
final inactiveDocumentProvider = Provider((ref) {
  final _repository = ref.read(markasInactiveDocumentRespositoryProvider);
  return MarkAsInactiveDocumentUsecase(_repository);
});

final validaterepotProvider = Provider((ref) {
  final _repository = ref.read(validationRespositoryProvider);
  return GetValidationReportUsecase(_repository);
});

final shareEnvelopeProvider = Provider((ref) {
  final _repository = ref.read(shareEnvelopeRepositoryProvider);
  return ShareEnevelopeUsecase(_repository);
});
final deleteEnvelopeProvider = Provider((ref){
  final _repository = ref.read(declineEnvelopeRepositoryProvider);
  return DeleteEnvelopeUsecase(_repository);
});
final envelopeDetailsProvider = Provider((ref){
  final _repository = ref.read(enevelopeDetailsRepositoryProvider);
  return GetEnvelopeDetailsUsecase(_repository);
});

final shareEnvelopeUsecaseProvider =
    StateNotifierProvider<ShareViewmodel, ShareEnevelopeState>((ref) {
  final shareEnvelopeUsecase = ref.read(shareEnvelopeProvider);
  return ShareViewmodel(shareEnvelopeUsecase);
});



final otherActionsPageProvider =
    StateNotifierProvider<OtherActionsViewmodel, OtherActionsState>((ref) {
  final getRecallDataUsecase = ref.read(recalledProvider);
  final getInactiveDataUsecase = ref.read(inactiveProvider);
  final sendReminderUsecase = ref.read(sendReminderProvider);
  final markAsInactiveDocumentUsecase = ref.read(inactiveDocumentProvider);
  final getRemarksUsecase = ref.read(remarksProvider);
  final validationReportUsecase = ref.read(validaterepotProvider);
  final getDocumentidsUsecase = ref.read(documentIdsProvider);
  final certificateUsecase    = ref.read(certificateProvider);
  final customstatusUsecase    = ref.read(customstatusesprovider);
  final getAllAttachmentsUseCase = ref.read(attachmentsProvider);
  final postAttachmentUsecase   = ref.read(postAttachmentProvider);
  final deleteAttachmentUsecase  = ref.read(deleteAttachmentProvider);
  final declineEnvelopeUsecase  = ref.read(declineProvider);
  final deleteEnvelopeUsecase    = ref.read(deleteEnvelopeProvider);
  final saveEnvelopeUsecase     = ref.read(savestatusProvider);
  final envelopeDetailsUsecase  = ref.read(envelopeDetailsProvider);

  return OtherActionsViewmodel(
      getRecallDataUsecase,
      getInactiveDataUsecase,
      markAsInactiveDocumentUsecase,
      sendReminderUsecase,
      getRemarksUsecase,
      validationReportUsecase,
      getDocumentidsUsecase,
      certificateUsecase,
      getAllAttachmentsUseCase,
      postAttachmentUsecase,
      deleteAttachmentUsecase,
      declineEnvelopeUsecase,
      deleteEnvelopeUsecase, 
      customstatusUsecase,
      saveEnvelopeUsecase,
      envelopeDetailsUsecase);
});
