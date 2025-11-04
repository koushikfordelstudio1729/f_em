import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/success_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/document_viewer_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/other_actions_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/common_success_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/empty_attachment_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/download_certificate_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/validationreport_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/custom_list_statuses_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_ids_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_details_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_customstatus_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_envelope_details_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_remarks_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_validation_report_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/mark_as_inactive_envelope_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/recall_envelope_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/send_reminder_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/usecases/decline_envelope_usecase.dart';
import '../../domain/usecases/delete_attachment_usecase.dart';
import '../../domain/usecases/delete_envelope_usecase.dart';
import '../../domain/usecases/get_all_attachments_usecase.dart';
import '../../domain/usecases/get_certificate_usecase.dart';
import '../../domain/usecases/get_documentids_usecase.dart';
import '../../domain/usecases/mark_as_inactive_document_usecase.dart';
import '../../domain/usecases/post_attachment_usecase.dart';
import '../../domain/usecases/update_status_usecase.dart';
import '../providers/envelope_list_provider.dart';
import '../views/widgets/custom_status_sheet.dart';
import '../views/widgets/envelopes_types/show_attachment_widget.dart';

class OtherActionsViewmodel extends StateNotifier<OtherActionsState> {
  RecallEnvelopeUsecase _recallEnvelopeUsecase;
  MarkAsInactiveEnvelopeUsecase _markAsInactiveEnvelopeUsecase;
  SendReminderUsecase _sendReminderUsecase;
  MarkAsInactiveDocumentUsecase _markAsInactiveDocumentUsecase;
  GetRemarksSummaryUsecase _remarksSummaryUsecase;
  GetValidationReportUsecase _getValidationReportUsecase;
  GetDocumentidsUsecase _getDocumentIdsUsecase;
  GetCertificateUsecase _getCertificateUsecase;
  DeleteEnvelopeUsecase _deleteEnvelopeUsecase;
  GetAllAttachmentsUsecase _getAllAttachmentsUseCase;
  PostAttachmentUsecase _postAttachmentUsecase;
  DeleteAttachmentUsecase _deleteAttachmentUsecase;
  DeclineEnvelopeUsecase _declineEnvelopeUsecase;
  GetCustomstatusUsecase _getCustomStatusesUsecase;
  UpdateStatusUsecase _updateStatusUsecase;
  GetEnvelopeDetailsUsecase _envelopeDetailsUsecase;

  OtherActionsViewmodel(
      this._recallEnvelopeUsecase,
      this._markAsInactiveEnvelopeUsecase,
      this._markAsInactiveDocumentUsecase,
      this._sendReminderUsecase,
      this._remarksSummaryUsecase,
      this._getValidationReportUsecase,
      this._getDocumentIdsUsecase,
      this._getCertificateUsecase,
      this._getAllAttachmentsUseCase,
      this._postAttachmentUsecase,
      this._deleteAttachmentUsecase,
      this._declineEnvelopeUsecase,
      this._deleteEnvelopeUsecase,
      this._getCustomStatusesUsecase,
      this._updateStatusUsecase,
      this._envelopeDetailsUsecase)
      : super(OtherActionsState());

  Future<void> recallEnvelope(BuildContext context, int workflowId,
      String recallStr, WidgetRef ref, bool isInSide) async {
    try {
      state = state.copyWith(isLoading: true);
      final commonResponseEntity =
          await _recallEnvelopeUsecase.call(workflowId, recallStr);
      if (commonResponseEntity.isSuccess) {
        Navigator.pop(context);
        // ignore: use_build_context_synchronously
        if (isInSide) ref.invalidate(documentDetailsProvider);
        openCustomBottomSheet(
            context: context,
            enableSwipeDownToClose: false,
            enableTapToClose: false,
            child: CommonSuccessWidget(entity: commonResponseEntity));
      } else {
        Navigator.pop(context);
        ref.invalidate(otherActionsPageProvider);
        final errorSnackbar = ErrorSnackbarWidget(
          message: 'Couldn\'t recall the envelope. please try again',
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> postAttachmentData(BuildContext context, String? base64FileData,
      String? fileName, int documentId, int workflowId, WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);
      final postAttachments = await _postAttachmentUsecase.call(
          base64FileData!, fileName!, documentId);
      if (postAttachments.isSuccess!) {
        Navigator.pop(context);
        state = state.copyWith(isLoading: false);
        ref.refresh(otherActionsDataSourceProvider);

        var successSnackBar = SuccessSnackbarWidget(
          message:
              AppLocalizations.of(context)!.attachment_added_successfully ??
                  'Attachment added successfully',
          duration: const Duration(seconds: 4),
        );

        ScaffoldMessenger.of(context)
            .showSnackBar(successSnackBar.createSnackBar());
      } else {
        // ref.invalidate(otherActionsPageProvider);
        const errorSnackbar = ErrorSnackbarWidget(
          message: 'Couldn\'t upload the atatchment. please try again',
          duration: Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> deleteAttachment(
      int documentId, BuildContext context, WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);

      final deleteAttachment = await _deleteAttachmentUsecase.call(documentId);
      state = state.copyWith(isLoading: false);
      if (deleteAttachment.isSuccess!) {
        final successSnackBar = SuccessSnackbarWidget(
          message: deleteAttachment.messages![0],
          duration: const Duration(seconds: 4),
        );

        ScaffoldMessenger.of(context)
            .showSnackBar(successSnackBar.createSnackBar());
      } else {
        final errorSnackbar = ErrorSnackbarWidget(
          message: deleteAttachment.messages![0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> getAllAttachments(BuildContext context, int workflowId,
      WidgetRef ref, bool isFromAddatatchments) async {
    try {
      state = state.copyWith(isLoading: true);
      final allAttachments = await _getAllAttachmentsUseCase.call(workflowId);
      if (isFromAddatatchments) {
        Navigator.pop(context);
      }
      if (allAttachments.isSuccess!) {
        state = state.copyWith(isLoading: false);
        ref.refresh(otherActionsDataSourceProvider);
        openCustomBottomSheet(
            context: context,
            enableSwipeDownToClose: true,
            enableTapToClose: true,
            child: ShowAttachmentWidget(
              attachments: allAttachments.response!,
              workflowId: workflowId.toString(),
            ));
      } else {
        state = state.copyWith(isLoading: false);
        openCustomBottomSheet(
            context: context,
            child: EmptyAttachmentWidget(workflowId: workflowId.toString()));
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> _updateStatus(
      BuildContext context, int workflowId, int statusID) async {
    try {
      state = state.copyWith(isLoading: true);
      final updateStatus =
          await _updateStatusUsecase.call(workflowId, statusID);

      if (updateStatus.isSuccess) {
        state = state.copyWith(isLoading: false);
        Navigator.pop(context);
        final successSnackBar = SuccessSnackbarWidget(
          message: updateStatus.messages[0],
          duration: const Duration(seconds: 4),
        );

        ScaffoldMessenger.of(context)
            .showSnackBar(successSnackBar.createSnackBar());
      } else {
        Navigator.pop(context);
        final errorSnackbar = ErrorSnackbarWidget(
          message: updateStatus.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
    // if(updateStatus)
  }

  Future<EnvelopeDetailsEntity?> getEnvelopeDetails(
      BuildContext context, int wokrkflowId, String? status) async {
    try {
      state = state.copyWith(isLoading: true);
      final envelopeDetails =
          await _envelopeDetailsUsecase.call(wokrkflowId, status!);
      if (envelopeDetails.isSuccess) {
        state = state.copyWith(
            isLoading: false, envelopeDetailsEntity: envelopeDetails.response);
        return envelopeDetails.response;
      } else {
        state = state.copyWith(isLoading: false);

        Navigator.pop(context);
        state = state.copyWith(isLoading: false);
        final errorSnackbar = ErrorSnackbarWidget(
          message: envelopeDetails.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
      return null;
    }
  }

  Future<void> getCustomStatuses(
      BuildContext context, WidgetRef ref, int workflowId) async {
    try {
      state = state.copyWith(isLoading: true);
      final listStatuses = await _getCustomStatusesUsecase.call();
      if (listStatuses.isSuccess) {
        state = state.copyWith(isLoading: false);
        // ref.invalidate(otherActionsPageProvider);
        // Navigator.pop(context);
        // ref.invalidate(otherActionsPageProvider);

        void onStatusSelected(CustomEntity item) {
          // Add your status selection logic here
          print(
              'Status is ${item.description} and status id is ${item.statusID}');
          state = state.copyWith(onStatusSelected: item);
          _updateStatus(context, workflowId, item.statusID!);

          // Perform any additional actions needed
        }

        // Show bottom sheet with the statuses
        openCustomBottomSheet(
          context: context,
          child: CustomStatusSheet(
            cusomentities: listStatuses.responses,
            onStatusSelected: onStatusSelected,
          ),
        );
      } else {
        Navigator.pop(context);
        state = state.copyWith(isLoading: false);
        final errorSnackbar = ErrorSnackbarWidget(
          message: listStatuses.messages![0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> getRemarks(BuildContext context, int workFlowId, String status,
      bool isRequiredtogoback, WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);
      final remarks = await _remarksSummaryUsecase.call(workFlowId, status);
      state = state.copyWith(isLoading: false);
      ref.refresh(otherActionsDataSourceProvider);

      if (remarks.isSuccess) {
        if (isRequiredtogoback) {
          Navigator.pop(context);
        }
        return showDialog<void>(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text(AppLocalizations.of(context)!.remarks ?? 'Remarks'),
              content: Text(remarks.remarksResponseEntity!.remarks ?? ''),
              actions: <Widget>[
                TextButton(
                  child: Text(AppLocalizations.of(context)!.okay ?? 'Okay'),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            );
          },
        );
      } else {
        Navigator.pop(context);
        final errorSnackbar = ErrorSnackbarWidget(
          message: remarks.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> downloadCertificate(
      BuildContext context, int documentId, WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);

      final certificateResponse = await _getCertificateUsecase.call(documentId);
    } catch (e) {
      state.copyWith(isLoading: false);
    }
  }

  Future<void> declineEnvelope(BuildContext context, String comment,
      String workFlowId, WidgetRef ref, bool isInside) async {
    try {
      state = state.copyWith(isLoading: true);
      final declinedResponse =
          await _declineEnvelopeUsecase.call(workFlowId, comment);
      if (declinedResponse.isSuccess &&
          declinedResponse.messages[0]!.contains('Successfully')) {
        Navigator.pop(context);
        // ignore: use_build_context_synchronously
        if (isInside) {
          ref.invalidate(documentDetailsProvider);
        }
        openCustomBottomSheet(
            // ignore: use_build_context_synchronously
            context: context,
            enableSwipeDownToClose: false,
            enableTapToClose: false,
            child: CommonSuccessWidget(entity: declinedResponse));
      } else {
        Navigator.pop(context);
        ref.invalidate(otherActionsPageProvider);
        final errorSnackbar = ErrorSnackbarWidget(
          message: declinedResponse.messages[0]!,
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> deleteEnvelope(
      BuildContext context, int workFlowId, WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);

      final deleteEnvelopeResponse =
          await _deleteEnvelopeUsecase.call(workFlowId);
      state = state.copyWith(isLoading: false);
      if (deleteEnvelopeResponse.isSuccess) {
        Navigator.pop(context);
        ref.refresh(inactiveListProvider);
        final successSnackBar = SuccessSnackbarWidget(
          message: deleteEnvelopeResponse.messages[0],
          duration: const Duration(seconds: 4),
        );

        ScaffoldMessenger.of(context)
            .showSnackBar(successSnackBar.createSnackBar());
      } else {
        Navigator.pop(context);
        ref.invalidate(otherActionsPageProvider);
        final errorSnackbar = ErrorSnackbarWidget(
          message: deleteEnvelopeResponse.messages[0]!,
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> getValidationReport(
      BuildContext context, String documentId, WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);

      final validationReport =
          await _getValidationReportUsecase.call(documentId);
      state = state.copyWith(
          isLoading: false,
          responseEntity: null,
          validationReportEntity: validationReport);
      if (state.validationReportEntity!.isSuccess != true) {
        Navigator.pop(context);
        ref.invalidate(otherActionsDataSourceProvider);
        final errorSnackbar = ErrorSnackbarWidget(
          message: state.validationReportEntity!.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      } else {
        Navigator.pop(context);
        ref.invalidate(otherActionsDataSourceProvider);
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ValidationreportWidget(
                  response: state.validationReportEntity!.response!),
            ));
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> markAsInactiveDocument(BuildContext context, int documentId,
      WidgetRef ref, bool isInside, String? status) async {
    try {
      state = state.copyWith(isLoading: true);
      final markAsInactiveMessage =
          await _markAsInactiveDocumentUsecase.call(documentId);
      if (markAsInactiveMessage.isSuccess) {
        Navigator.pop(context);
        if (isInside) {
          ref.invalidate(documentDetailsProvider);
        }
        openCustomBottomSheet(
            context: context,
            child: CommonSuccessWidget(
              entity: markAsInactiveMessage,
              status: status,
            ));
      } else {
        Navigator.pop(context);
        ref.invalidate(otherActionsPageProvider);
        final errorSnackbar = ErrorSnackbarWidget(
          message: markAsInactiveMessage.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> markAsInactiveEnvelope(BuildContext context, int workFlowId,
      String status, int documentId, WidgetRef ref, bool isInside) async {
    try {
      state = state.copyWith(isLoading: true);
      final markAsInactiveMessage =
          await _markAsInactiveEnvelopeUsecase.call(workFlowId, status, 0);
      if (markAsInactiveMessage.isSuccess) {
        Navigator.pop(context);
        if (isInside) {
          ref.invalidate(documentDetailsProvider);
          Navigator.pop(context);
        }
        openCustomBottomSheet(
            context: context,
            child: CommonSuccessWidget(
                entity: markAsInactiveMessage, status: status));
      } else {
        Navigator.pop(context);
        ref.invalidate(otherActionsPageProvider);
        final errorSnackbar = ErrorSnackbarWidget(
          message: markAsInactiveMessage.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<int> getDocumentIds(
      BuildContext context,
      String workFlowId,
      WidgetRef ref,
      String status,
      String base64FileData,
      String fileName) async {
    List<int> documentids = [];
    try {
      state = state.copyWith(isLoading: true);
      final _getDocumentIds = await _getDocumentIdsUsecase.call(workFlowId);
      if (_getDocumentIds.isSuccess) {
        if (status == AppLocalizations.of(context)!.pending_c) {
          state = state.copyWith(isLoading: false);
        }
        List<ResponseEntity> documentIds = _getDocumentIds.response;

        for (int i = 0; i < documentIds.length; i++) {
          documentids.add(documentIds[i].documentId);
        }
        // ref.invalidate(otherActionsDataSourceProvider);
        // ref.invalidate(otherActionsDataSourceProvider);
        if (status == AppLocalizations.of(context)!.certificate) {
          final certificateResponse =
              await _getCertificateUsecase.call(documentids[0]);
          // Navigator.pop(context);
          state = state.copyWith(isLoading: false);
          if (certificateResponse.isSuccess!) {
            Navigator.pop(context);
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => DownloadCertificateWidget(
                          base64String: certificateResponse.response!,
                          title: AppLocalizations.of(context)!.certificate ??
                              'Certificate',
                        )));
          } else {
            final errorSnackbar = ErrorSnackbarWidget(
              message: certificateResponse.messages![0],
              duration: const Duration(seconds: 4),
            );
            ScaffoldMessenger.of(context)
                .showSnackBar(errorSnackbar.createSnackBar());
          }
        } else if (status == AppLocalizations.of(context)!.attachments) {
          // Navigator.pop(context);
          postAttachmentData(context, base64FileData, fileName, documentids[0],
              int.parse(workFlowId), ref);
        }
      } else {
        Navigator.pop(context);
        ref.invalidate(otherActionsPageProvider);
        final errorSnackbar = ErrorSnackbarWidget(
          message: _getDocumentIds.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
    return documentids[0];
  }

  Future<void> sendReminder(
      BuildContext context, int workFlowId, WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);
      final sendReminderMessage = await _sendReminderUsecase.call(workFlowId);
      state = state.copyWith(isLoading: false);
      if (sendReminderMessage.isSuccess) {
        Navigator.pop(context);
        openCustomBottomSheet(
            context: context,
            child: CommonSuccessWidget(entity: sendReminderMessage));
      } else {
        Navigator.pop(context);
        ref.invalidate(otherActionsPageProvider);
        final errorSnackbar = ErrorSnackbarWidget(
          message: sendReminderMessage.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }
}
