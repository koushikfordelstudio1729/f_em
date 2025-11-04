class FlexiEsignResponseEntity {
  final String? transactionNumber;
  final String? responseCode;
  final List<int>? documentIds;
  final String? redirectURL;
  final bool isSuccess;

  const FlexiEsignResponseEntity({
    this.transactionNumber,
    this.responseCode,
    this.documentIds,
    this.redirectURL,
    this.isSuccess = false,
  });

  FlexiEsignResponseEntity copyWith({
    String? transactionNumber,
    String? responseCode,
    List<int>? documentIds,
    String? redirectURL,
    bool? isSuccess,
  }) {
    return FlexiEsignResponseEntity(
      transactionNumber: transactionNumber ?? this.transactionNumber,
      responseCode: responseCode ?? this.responseCode,
      documentIds: documentIds ?? this.documentIds,
      redirectURL: redirectURL ?? this.redirectURL,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  @override
  toString() {
    return 'FlexiEsignResponseEntity(transactionNumber: $transactionNumber, responseCode: $responseCode, documentIds: $documentIds, redirectURL: $redirectURL, isSuccess: $isSuccess)';
  }
}
