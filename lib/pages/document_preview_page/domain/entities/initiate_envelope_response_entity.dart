class InitiateEnvelopeResponseEntity {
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

  InitiateEnvelopeResponseEntity({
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

  InitiateEnvelopeResponseEntity copyWith({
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
    return InitiateEnvelopeResponseEntity(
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

  @override
  String toString() {
    return 'InitiateEnvelopeResponseEntity(referenceNo: $referenceNo, documentNumberList: $documentNumberList, documentIdList: $documentIdList, status: $status, workflowId: $workflowId, signedDocument: $signedDocument, url: $url, parallelSigningURLs: $parallelSigningURLs, isSuccess: $isSuccess, messages: $messages, redirectUrl: $redirectUrl, transactionNumber: $transactionNumber, responseCode: $responseCode)';
  }
}
