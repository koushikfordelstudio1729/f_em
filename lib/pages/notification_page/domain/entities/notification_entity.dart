// notification api response
// {
//             "NotificationId": 1,
//             "WorklfowId": 86641,
//             "NotificationDate": "1/30/2025 2:51:31 PM",
//             "Remarks": null,
//             "DeclinedBy": null,
//             "Comments": null,
//             "CommentedBy": null,
//             "DelegatedTo": null,
//             "DelegatedBy": null
//         },

class NotificationEntity {

  final int notificationId;
  final String time;
  final int workflowId;
  final String? workflowTitle;
  final String? initiatorName;
  final String? initiatorEmail;
  final String? comments;
  final String? commentedBy;
  final String? deletegatedBy;
  final String? deletegatedTo;
  final String? declinedBy;
  final String? remarks;


  NotificationEntity({
    required this.notificationId,
    required this.time,
    required this.workflowId,
    this.workflowTitle,
    this.initiatorName,
    this.initiatorEmail,
    this.comments,
    this.commentedBy,
    this.deletegatedBy,
    this.deletegatedTo,
    this.declinedBy,
    this.remarks,
  });

  NotificationEntity copywith ({
    int? notificationId,
    String? time,
    int? workflowId,
    String? workflowTitle,
    String? initiatorName,
    String? initiatorEmail,
    String? comments,
    String? commentedBy,
    String? deletegatedBy,
    String? deletegatedTo,
    String? declinedBy,
    String? remarks,
  }) {
    return NotificationEntity(
      notificationId: notificationId ?? this.notificationId,
      time: time ?? this.time,
      workflowId: workflowId ?? this.workflowId,
      workflowTitle: workflowTitle ?? this.workflowTitle,
      initiatorName: initiatorName ?? this.initiatorName,
      initiatorEmail: initiatorEmail ?? this.initiatorEmail,
      comments: comments ?? this.comments,
      commentedBy: commentedBy ?? this.commentedBy,
      deletegatedBy: deletegatedBy ?? this.deletegatedBy,
      deletegatedTo: deletegatedTo ?? this.deletegatedTo,
      declinedBy: declinedBy ?? this.declinedBy,
      remarks: remarks ?? this.remarks,
    );
  }
}
