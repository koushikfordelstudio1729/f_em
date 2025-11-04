import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../commons/components/snackbar/app/views/error_snackbar_widget.dart';
import '../../domain/usecases/document_details_usecase.dart';
import 'document_details_state.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DocumentDetailsViewmodel extends StateNotifier<DocumentDetailsState> {
  final DocumentDetailsUsecase _getDocumentDetailsUsecase;
  final String? workFlowId;

  DocumentDetailsViewmodel(this._getDocumentDetailsUsecase, this.workFlowId)
      : super(DocumentDetailsState());

  Future<void> initState() async {
    state = state.copyWith(
      isLoading: true,
    );
  }

  Future<void> getDocumentDetails(
      BuildContext context, int workflowId, String status) async {
    try {
      state = state.copyWith(isLoading: true);

      if (status != AppLocalizations.of(context)!.drafts) {
        final documentDetailsResponse =
            await _getDocumentDetailsUsecase.call(workflowId);
        state =
            state.copyWith(isLoading: false, entity: documentDetailsResponse);
        if (documentDetailsResponse.isSuccess) {
          documentDetailsResponse.response
              .removeWhere((element) => element.isAttachment);
        } else {
          var errorSnackbar = ErrorSnackbarWidget(
            message: documentDetailsResponse.messages[0],
            duration: const Duration(seconds: 4),
          );
          ScaffoldMessenger.of(context)
              .showSnackBar(errorSnackbar.createSnackBar());
        }
      } else {
        final draftsdeatilsEntity =
            await _getDocumentDetailsUsecase.callDocument(workflowId);

        state =
            state.copyWith(isLoading: false, draftsEntity: draftsdeatilsEntity);
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
      print('Error is $e');
    }
  }
}
