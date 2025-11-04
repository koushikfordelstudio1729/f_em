// {
//     "IsSuccess": true,
//     "Messages": null,
//     "ErrorCode": 0,
//     "Response": {
//         "ReferenceNo": "",
//         "DocumentNumberList": [
//             "OT/FEB/2025/87803"
//         ],
//         "DocumentIdList": null,
//         "Status": true,
//         "WorkflowId": 87803,
//         "URL": null,
//         "ParallelSigningURLs": null,
//         "TransactionNumber": "20250211201146715",
//         "RedirectURL": "https://authenticate.sandbox.emudhra.com//AadhaareSign.jsp?txnref=20250211201146715|49a00662d305d749d936897f90818b36b804a22fac43c2059b9fd7dd309199bd",
//         "ResponseCode": "49a00662d305d749d936897f90818b36b804a22fac43c2059b9fd7dd309199bd"
//     }
// }

import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';

class InitiateEnvelopeResponseModel {
  final String? referenceNo;
  final List<String>? documentNumberList;
  final List<String>? documentIdList;
  final bool? status;
  final int? workflowId;
  final List<String>? signedDocument;
  final String? url;
  final List<String>? parallelSigningURLs;
  final bool isSuccess;
  final List<String> messages;
  final String? redirectUrl;
  final String? transactionNumber;
  final String? responseCode;

  InitiateEnvelopeResponseModel({
    this.referenceNo,
    this.documentNumberList,
    this.documentIdList,
    this.status,
    this.workflowId,
    this.signedDocument,
    this.url,
    this.parallelSigningURLs,
    this.isSuccess = false,
    this.messages = const [],
    this.redirectUrl,
    this.transactionNumber,
    this.responseCode,
  });

  InitiateEnvelopeResponseModel copyWith({
    String? referenceNo,
    List<String>? documentNumberList,
    List<String>? documentIdList,
    bool? status,
    int? workflowId,
    List<String>? signedDocument,
    String? url,
    List<String>? parallelSigningURLs,
    bool? isSuccess,
    List<String>? messages,
    String? redirectUrl,
    String? transactionNumber,
    String? responseCode,
  }) {
    return InitiateEnvelopeResponseModel(
      referenceNo: referenceNo ?? this.referenceNo,
      documentNumberList: documentNumberList ?? this.documentNumberList,
      documentIdList: documentIdList ?? this.documentIdList,
      status: status ?? this.status,
      workflowId: workflowId ?? this.workflowId,
      signedDocument: signedDocument ?? this.signedDocument,
      url: url ?? this.url,
      parallelSigningURLs: parallelSigningURLs ?? this.parallelSigningURLs,
      isSuccess: isSuccess ?? this.isSuccess,
      messages: messages ?? this.messages,
      redirectUrl: redirectUrl ?? this.redirectUrl,
      transactionNumber: transactionNumber ?? this.transactionNumber,
      responseCode: responseCode ?? this.responseCode,
    );
  }

  factory InitiateEnvelopeResponseModel.fromJson(Map<String, dynamic>? json,
      bool isSuccess, Map<String, dynamic> response) {
    final messagesList = (response['Messages'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        [];

    // If json is null, return model with only isSuccess = true
    if (json == null) {
      return InitiateEnvelopeResponseModel(
        isSuccess: isSuccess,
        messages: messagesList,
      );
    }

    return InitiateEnvelopeResponseModel(
      referenceNo: Utils.getValue<String>(json, 'ReferenceNo'),
      documentNumberList: (json['DocumentNumberList'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      documentIdList: (json['DocumentIdList'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      status: json['Status'] as bool?,
      workflowId: json['WorkflowId'] as int?,
      signedDocument: (json['SignedDocument'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(), // Updated to handle List<String>
      url: json['URL'] as String?,
      parallelSigningURLs: (json['ParallelSigningURLs'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      isSuccess: isSuccess,
      messages: messagesList,
      redirectUrl: Utils.getValue<String>(json, 'RedirectURL'),
      transactionNumber: Utils.getValue<String>(json, 'TransactionNumber'),
      responseCode: Utils.getValue<String>(json, 'ResponseCode'),
    );
  }

  InitiateEnvelopeResponseEntity toEntity() {
    return InitiateEnvelopeResponseEntity(
      referenceNo: referenceNo,
      documentNumberList: documentNumberList,
      documentIdList: documentIdList,
      status: status,
      workflowId: workflowId,
      signedDocument: signedDocument,
      url: url,
      parallelSigningURLs: parallelSigningURLs,
      isSuccess: isSuccess,
      messages: messages,
      redirectUrl: redirectUrl,
      transactionNumber: transactionNumber,
      responseCode: responseCode,
    );
  }

  @override
  String toString() {
    return 'InitiateEnvelopeResponseModel(referenceNo: $referenceNo, documentNumberList: $documentNumberList, documentIdList: $documentIdList, status: $status, workflowId: $workflowId, signedDocument: $signedDocument, url: $url, parallelSigningURLs: $parallelSigningURLs)';
  }
}
