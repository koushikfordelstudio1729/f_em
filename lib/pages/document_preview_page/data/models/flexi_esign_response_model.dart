import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/flexi_esign_response_entity.dart';

class FlexiEsignResponseModel {
  final String? transactionNumber;
  final String? responseCode;
  final List<int>? documentIds;
  final String? redirectURL;
  final bool isSuccess;

  FlexiEsignResponseModel({
    this.transactionNumber,
    this.responseCode,
    this.documentIds,
    this.redirectURL,
    this.isSuccess = false,
  });

  FlexiEsignResponseModel copyWith({
    String? transactionNumber,
    String? responseCode,
    List<int>? documentIds,
    String? redirectURL,
    bool? isSuccess,
  }) {
    return FlexiEsignResponseModel(
      transactionNumber: transactionNumber ?? this.transactionNumber,
      responseCode: responseCode ?? this.responseCode,
      documentIds: documentIds ?? this.documentIds,
      redirectURL: redirectURL ?? this.redirectURL,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  factory FlexiEsignResponseModel.fromJson(
      Map<String, dynamic> json, bool isSuccess) {
    return FlexiEsignResponseModel(
      transactionNumber: Utils.getValue<String>(json, 'TransactionNumber'),
      responseCode: Utils.getValue<String>(json, 'ResponseCode'),
      documentIds: (json['DocumentIds'] as List<dynamic>?)
          ?.map((e) => e as int)
          .toList(),
      redirectURL: Utils.getValue<String>(json, 'RedirectURL'),
      isSuccess: isSuccess,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TransactionNumber'] = transactionNumber;
    data['ResponseCode'] = responseCode;
    data['DocumentIds'] = documentIds;
    data['RedirectURL'] = redirectURL;
    return data;
  }

  @override
  String toString() {
    return 'FlexiEsignResponseModel(transactionNumber: $transactionNumber, responseCode: $responseCode, documentIds: $documentIds, redirectURL: $redirectURL)';
  }

  FlexiEsignResponseEntity toEntity() {
    return FlexiEsignResponseEntity(
      transactionNumber: transactionNumber,
      responseCode: responseCode,
      documentIds: documentIds,
      redirectURL: redirectURL,
      isSuccess: isSuccess,
    );
  }
}
