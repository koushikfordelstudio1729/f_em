import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/dashboard_summary_entity.dart';
class DashboardSummaryModel {
  final String? response;

  DashboardSummaryModel({this.response});
  Map<String, dynamic> toJson(){
    return {
      'Response': response,
    };
  }
  factory DashboardSummaryModel.fromJson(Map<String, dynamic> json){
    return DashboardSummaryModel(
      response: json['Response'],
    );
  }

  DashboardSummaryEntity toEntity(){
    return DashboardSummaryEntity(
      count: response.toString(),
    );
  }
}