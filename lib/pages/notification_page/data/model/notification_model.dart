import 'package:em_signer_flutter/pages/notification_page/domain/entities/notification_entity.dart';

class NotificationModel {
  final int notificationId;
  final int? workflowId;
  final String time;
  final String? remarks;
  final String? declinedBy;
  final String? comments;
  final String? commentedBy;
  final String? delegatedTo;
  final String? delegatedBy;
  final String? workflowTitle;
  final String? initiatorName;
  final String? initiatorEmail;

  NotificationModel({
    required this.notificationId,
    this.workflowId,
    required this.time,
    this.remarks,
    this.comments,
    this.declinedBy,
    this.commentedBy,
    this.delegatedTo,
    this.delegatedBy,
    this.workflowTitle,
    this.initiatorName,
    this.initiatorEmail,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      notificationId: json['NotificationId'],
      workflowId: json['WorklfowId'],
      time: json['NotificationDate'],
      remarks: json['Remarks'],
      comments: json['Comments'],
      declinedBy: json['DeclinedBy'],
      commentedBy: json['CommentedBy'],
      delegatedTo: json['DelegatedTo'],
      delegatedBy: json['DelegatedBy'],
    );
  }

  NotificationEntity toEntity() {
    return NotificationEntity(
      notificationId: notificationId,
      time: time,
      workflowId: workflowId ?? 0,
      workflowTitle: workflowTitle,
      initiatorName: initiatorName,
      initiatorEmail: initiatorEmail,
      comments: comments,
      commentedBy: commentedBy,
      deletegatedBy: delegatedBy,
      deletegatedTo: delegatedTo,
      declinedBy: declinedBy,
      remarks: remarks,
    );
  }

  @override
  String toString() {
    return 'NotificationModel(notificationId: $notificationId, workflowId: $workflowId, time: $time, remarks: $remarks, declinedBy: $declinedBy, commentedBy: $commentedBy, delegatedTo: $delegatedTo, delegatedBy: $delegatedBy)';
  }
}
