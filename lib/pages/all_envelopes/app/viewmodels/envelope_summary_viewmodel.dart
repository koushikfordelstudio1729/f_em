import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/envelope_summary_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_all_envelopes_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_completed_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_declined_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_drafts_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_inactive_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_need_your_signature_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_purged_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_recalled_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_voided_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_waitingforothers_summary_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EnvelopeSummaryViewmodel extends StateNotifier<EnvelopeSummaryState> {
  final String selectedyear;
  final GetNeedYourSignatureSummaryUsecase
      _getEnvelopesNeedYourSignatureSummaryCount;
  final GetWaitingforothersSummaryUsecase
      _getEnvelopesWaitingforOthersSummaryCount;
  final GetCompletedSummaryUsecase _getEnvelopesCompletedSummaryCount;
  final GetPurgedSummaryUsecase _getEnvelopesPurgedSummaryCount;
  final GetInactiveSummaryUsecase _getEnvelopesInactiveSummaryCount;
  final GetVoidedSummaryUsecase _getEnvelopesVoidedSummaryCount;
  final GetDeclinedSummaryUsecase _getEnvelopesDeclinedSummaryCount;
  final GetRecalledSummaryUsecase _getEnvelopesRecalledSummaryCount;
  final GetAllEnvelopesSummaryUsecase _getAllEnvelopesSummaryCount;
  final GetDraftsSummaryUsecase _getDraftsEnvelopesSummaryCount;

  EnvelopeSummaryViewmodel(
      this._getEnvelopesNeedYourSignatureSummaryCount,
      this._getEnvelopesWaitingforOthersSummaryCount,
      this._getEnvelopesCompletedSummaryCount,
      this._getEnvelopesPurgedSummaryCount,
      this._getEnvelopesInactiveSummaryCount,
      this._getEnvelopesVoidedSummaryCount,
      this._getEnvelopesDeclinedSummaryCount,
      this._getEnvelopesRecalledSummaryCount,
      this._getAllEnvelopesSummaryCount,
      this._getDraftsEnvelopesSummaryCount,
      this.selectedyear
      )
      : super(EnvelopeSummaryState()) {
    getSummaryNeedYourSignatureCount(selectedyear);
  }

  Future<void> getSummaryNeedYourSignatureCount(String selectedyear) async {
    try {
      state = state.copyWith(isLoading: true);
      
      
      final needYourSignatureSummaryCount =
          await _getEnvelopesNeedYourSignatureSummaryCount.call('pending', selectedyear);
      final waitingforOthersSummaryCount =
          await _getEnvelopesWaitingforOthersSummaryCount.call('cosign', selectedyear);
      // final completedSummaryCount =
      //     await _getEnvelopesCompletedSummaryCount.call('completed', selectedyear);
      // final getpurgedSummaryCount =
      //     await _getEnvelopesPurgedSummaryCount.call('purged', selectedyear);
      // final getInactiveSummaryCount =
      //     await _getEnvelopesInactiveSummaryCount.call('inactive', selectedyear);
      // final getvoidedSummaryCount =
      //     await _getEnvelopesVoidedSummaryCount.call('voided', selectedyear);
      // final getDeclinedSummaryCount =
      //     await _getEnvelopesDeclinedSummaryCount.call('declined', selectedyear);
      // final getRecalledSummaryCount =
      //     await _getEnvelopesRecalledSummaryCount.call('recalled', selectedyear);
      // final getDraftsSummaryCount =
      //     await _getDraftsEnvelopesSummaryCount.call('drafts', selectedyear);
      // final getAllSummaryCount =
      //     await _getAllEnvelopesSummaryCount.call('all envelopes', selectedyear);

      state = state.copyWith(
          needYourSignatureSummaryCount:
              needYourSignatureSummaryCount.toString(),
          waitingforOthersSummaryCount: waitingforOthersSummaryCount.toString(),
          // completedSummaryCount: completedSummaryCount.toString(),
          // getpurgedSummaryCount: getpurgedSummaryCount.toString(),
          // getInactiveSummaryCount: getInactiveSummaryCount.toString(),
          // getVoidedSummaryCount: getvoidedSummaryCount.toString(),
          // getDeclinedSummaryCount: getDeclinedSummaryCount.toString(),
          // getRecalledSummaryCount: getRecalledSummaryCount.toString(),
          // getDraftsSummaryCount: getDraftsSummaryCount.toString(),
          // getAllSummaryCount: getAllSummaryCount.toString(),
          summaryData: null,
          isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }
}
