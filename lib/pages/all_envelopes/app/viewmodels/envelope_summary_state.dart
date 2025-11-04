import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/dashboard_summary_entity.dart';

class EnvelopeSummaryState {
  final DashboardSummaryEntity? summaryData;
  final bool isLoading;
  final String needYourSignatureSummaryCount;
  final String  waitingforOthersSummaryCount;
  final String  completedSummaryCount;
  final String getpurgedSummaryCount;
  final String getInactiveSummaryCount;
  final String getVoidedSummaryCount;
  final String getDeclinedSummaryCount;
  final String getRecalledSummaryCount;
  final String getDraftsSummaryCount;
  final String getAllSummaryCount;

  EnvelopeSummaryState({
    this.summaryData, 
    this.isLoading= true, 
    this.needYourSignatureSummaryCount ='0', 
    this.waitingforOthersSummaryCount ='0', 
    this.completedSummaryCount= '0', 
    this.getpurgedSummaryCount ='0', 
    this.getInactiveSummaryCount= '0',
    this.getVoidedSummaryCount= '0',
    this.getDeclinedSummaryCount ='0', 
    this.getRecalledSummaryCount= '0', 
    this.getDraftsSummaryCount= '0', 
    this.getAllSummaryCount= '0'});

  EnvelopeSummaryState copyWith({
    DashboardSummaryEntity? summaryData, 
    bool? isLoading,
    final String? needYourSignatureSummaryCount,
    final String?  waitingforOthersSummaryCount,
    final String?  completedSummaryCount,
    final String? getpurgedSummaryCount,
    final String? getInactiveSummaryCount,
    final String? getVoidedSummaryCount,
    final String? getDeclinedSummaryCount,
    final String? getRecalledSummaryCount,
    final String? getDraftsSummaryCount,
    final String? getAllSummaryCount,
  }){
    return EnvelopeSummaryState(
      summaryData: summaryData?? this.summaryData,
      needYourSignatureSummaryCount: needYourSignatureSummaryCount ?? this.needYourSignatureSummaryCount,
      waitingforOthersSummaryCount: waitingforOthersSummaryCount ?? this.waitingforOthersSummaryCount,
      completedSummaryCount: completedSummaryCount ?? this.completedSummaryCount,
      getpurgedSummaryCount: getpurgedSummaryCount ?? this.getpurgedSummaryCount,
      getInactiveSummaryCount: getInactiveSummaryCount ?? this.getInactiveSummaryCount,
      getVoidedSummaryCount: getVoidedSummaryCount ?? this.getVoidedSummaryCount,
      getDeclinedSummaryCount: getDeclinedSummaryCount ?? this.getDeclinedSummaryCount,
      getRecalledSummaryCount: getRecalledSummaryCount ?? this.getRecalledSummaryCount,
      getDraftsSummaryCount:  getDraftsSummaryCount ?? this.getDraftsSummaryCount,
      getAllSummaryCount: getAllSummaryCount ?? this.getAllSummaryCount,
      isLoading:  isLoading ?? this.isLoading,

    );
  }

}