// "eSignParams": {
//         "AuthId": "qyb9r88gm8fz6fdysdh4",
//         "Nonce": "731536978777",
//         "TransactionNumber": "20250211202006340",
//         "ResponseCode": "a5fdac76a2be4d2385fedfd13999aa2160d82af4e5e7521ffa76aaab929272d6",
//         "SignerId": "sales",
//         "Pin": "123456",
//         "OtpType": "s",
//         "Otp": "1234",
//         "EsignVersion": 3
//     },

class ESignParamsDto {
  final String? authId;
  final String? nonce;
  final List<int>? documentIds;
  final int esignVersion;
  final String? otp;
  final String? otpType;
  final String? pin;
  final String responseCode;
  final String? signerId;
  final String transactionNumber;

  ESignParamsDto({
    this.authId,
    this.nonce,
    required this.esignVersion,
    this.documentIds,
    this.otp,
    this.otpType,
    this.pin,
    required this.responseCode,
    this.signerId,
    required this.transactionNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      if (authId != null) 'AuthId': authId,
      if (nonce != null) 'Nonce': nonce,
      'EsignVersion': esignVersion,
      if (otp != null) 'Otp': otp,
      if (otpType != null) 'OtpType': otpType,
      if (pin != null) 'Pin': pin,
      'ResponseCode': responseCode,
      if (signerId != null) 'SignerId': signerId,
      'TransactionNumber': transactionNumber,
      if (documentIds != null && documentIds!.isNotEmpty)
        'DocumentIds': documentIds,
    };
  }
}
