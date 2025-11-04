import 'dart:convert';

class PaymentResponse {
  final PayuResponse payuResponse;
  final dynamic merchantResponse;

  PaymentResponse({
    required this.payuResponse,
    this.merchantResponse,
  });

  factory PaymentResponse.fromJson(Map<String, dynamic> json, String selectedPlan, String billingFrequency, String emailId, String countryCode) {
    var payuResponseData = json['payuResponse'];
    PayuResponse parsedPayuResponse;
    
    if (payuResponseData is String) {
      // If it's a string, try to parse it as JSON
      try {
        Map<String, dynamic> payuMap = jsonDecode(payuResponseData);
        parsedPayuResponse = PayuResponse.fromJson(payuMap, selectedPlan, billingFrequency, emailId, countryCode);
      } catch (e) {
        throw Exception('Failed to parse PayuResponse string: $e');
      }
    } else if (payuResponseData is Map<String, dynamic>) {
      // If it's already a Map, use it directly
      parsedPayuResponse = PayuResponse.fromJson(payuResponseData, selectedPlan, billingFrequency, emailId, countryCode);
    } else {
      throw Exception('Invalid PayuResponse format');
    }

    return PaymentResponse(
      payuResponse: parsedPayuResponse,
      merchantResponse: json['merchantResponse'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'payuResponse': payuResponse.toJson(),
      'merchantResponse': merchantResponse,
    };
  }
}

// PayU response model
class PayuResponse {
  final String id;
  final String mode;
  final String status;
  final String unmappedstatus;
  final String key;
  final String txnid;
  final String transactionFee;
  final String amount;
  final String discount;
  final String addedon;
  final String productinfo;
  final String firstname;
  final String email;
  final String phone;
  final String hash;
  final String field9;
  final String paymentSource;
  final String pgType;
  final String bankRefNo;
  final String ibiboCode;
  final String errorCode;
  final String errorMessage;
  final int isSeamless;
  final String surl;
  final String furl;
  final String? plan;
  final String? subscription;
  final String? countryCode;
  final String? totalAmount;
  final bool? isPlanUpgrade;

  PayuResponse({
    required this.id,
    required this.mode,
    required this.status,
    required this.unmappedstatus,
    required this.key,
    required this.txnid,
    required this.transactionFee,
    required this.amount,
    required this.discount,
    required this.addedon,
    required this.productinfo,
    required this.firstname,
    required this.email,
    required this.phone,
    required this.hash,
    required this.field9,
    required this.paymentSource,
    required this.pgType,
    required this.bankRefNo,
    required this.ibiboCode,
    required this.errorCode,
    required this.errorMessage,
    required this.isSeamless,
    required this.surl,
    required this.furl,
     this.plan,
    this.subscription,
    this.countryCode,
    this.totalAmount,
    this.isPlanUpgrade,
  });

  factory PayuResponse.fromJson(Map<String, dynamic> json, String selectedPlan, String billingFrequency, String emailId, String countryCode) {
    return PayuResponse(
      id: json['id'].toString(),
      mode: json['mode'] ?? '',
      status: json['status'] ?? '',
      unmappedstatus: json['unmappedstatus'] ?? '',
      key: json['key'] ?? '',
      txnid: json['txnid'] ?? '',
      transactionFee: json['transaction_fee'] ?? '',
      amount: json['amount'] ?? '',
      discount: json['discount'] ?? '',
      addedon: json['addedon'] ?? '',
      productinfo: json['productinfo'] ?? '',
      firstname: json['firstname'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      hash: json['hash'] ?? '',
      field9: json['field9'] ?? '',
      paymentSource: json['payment_source'] ?? '',
      pgType: json['PG_TYPE'] ?? '',
      bankRefNo: json['bank_ref_no'] ?? '',
      ibiboCode: json['ibibo_code'] ?? '',
      errorCode: json['error_code'] ?? '',
      errorMessage: json['Error_Message'] ?? '',
      isSeamless: json['is_seamless'] ?? 0,
      surl: json['surl'] ?? '',
      furl: json['furl'] ?? '',
      plan: selectedPlan,
      subscription: billingFrequency,
      countryCode: countryCode,
      totalAmount: json['amount'],
      isPlanUpgrade: true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mode': mode,
      'status': status,
      'unmappedstatus': unmappedstatus,
      'key': key,
      'txnid': txnid,
      'transaction_fee': transactionFee,
      'amount': amount,
      'discount': discount,
      'addedon': addedon,
      'productinfo': productinfo,
      'firstname': firstname,
      'email': email,
      'phone': phone,
      'hash': hash,
      'field9': field9,
      'payment_source': paymentSource,
      'PG_TYPE': pgType,
      'bank_ref_no': bankRefNo,
      'ibibo_code': ibiboCode,
      'error_code': errorCode,
      'Error_Message': errorMessage,
      'is_seamless': isSeamless,
      'surl': surl,
      'furl': furl,
      'Plan': plan,
      'Subscription': subscription,
      'CountyCode': countryCode,
      'EmailId':email,
      'paymentRefCode': txnid,
      'TotalAmount': totalAmount,
      'IsPlanUpgrade': isPlanUpgrade ?? false,


    };
  }
}