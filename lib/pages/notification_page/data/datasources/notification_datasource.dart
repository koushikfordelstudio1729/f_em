import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/notification_page/data/model/notification_model.dart';

class NotificationRemoteDataSource {
  final DioClient dioClient;
  final ErrorHandler errorHandler;

  NotificationRemoteDataSource(this.dioClient, this.errorHandler);

  Future<List<NotificationModel>> fetchNotifications() async {
    final url = ApiEndpoints.getUserNotifications.path;
    try {
      final response = await dioClient.dio.get(url);
      if (response.statusCode == 200 && response.data['Response'] != null) {
        List<NotificationModel> notifications = [];
        
        for (var notificationJson in response.data['Response']) {
          final notification = NotificationModel.fromJson(notificationJson);
          // final workflowDetails = await _fetchWorkflowDetails(notification.workflowId);
          
          notifications.add(NotificationModel(
            notificationId: notification.notificationId,
            workflowId: notification.workflowId,
            time: notification.time,
            remarks: notification.remarks,
            declinedBy: notification.declinedBy,
            comments: notification.comments,
            commentedBy: notification.commentedBy,
            delegatedTo: notification.delegatedTo,
            delegatedBy: notification.delegatedBy,
            // workflowTitle: workflowDetails.documentName,
            // initiatorName: workflowDetails.initiatorName,
            // initiatorEmail: workflowDetails.initiatorEmail
            workflowTitle: "No Data",
            initiatorName: "No Data",
            initiatorEmail: "No Data",
          ));
        }
        return notifications;
      } else {
        throw Exception('Failed to fetch notifications');
      }
    } on DioException catch (e) {
      throw Exception('Error fetching notifications: ${errorHandler.handleNetworkError(e)}');
    } catch (e) {
      throw Exception('Error fetching notifications: ${errorHandler.handleGenericError(e)}');
    }
  }

  // Future<WorkflowDetails> _fetchWorkflowDetails(int workflowId) async {
  //   final url = ApiEndpoints.getWorkFlowInfo.path;
  //   try {
  //     final response = await dioClient.dio.get(
  //       url, 
  //       queryParameters: {'workflowid': workflowId}
  //     );
      
  //     if (response.statusCode == 200) {
  //       final documentInfo = response.data['Response']['DocumentInfo'][0];
  //       final initiator = response.data['Response']['Initiator'];
        
  //       return WorkflowDetails(
  //         documentName: documentInfo['DocumentName'],
  //         initiatorName: initiator['Name'],
  //         initiatorEmail: initiator['EmailID']
  //       );
  //     } else {
  //       throw Exception('Failed to fetch workflow details');
  //     }
  //   } catch (e) {
  //     throw Exception('Error fetching workflow details: $e');
  //   }
  // }
}

class WorkflowDetails {
  final String documentName;
  final String initiatorName;
  final String initiatorEmail;

  WorkflowDetails({
    required this.documentName,
    required this.initiatorName,
    required this.initiatorEmail,
  });
}