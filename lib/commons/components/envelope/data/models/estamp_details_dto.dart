class EStampDetailsDTO {
  final String firstparty;
  final String secondparty;
  final String stampDutyAmount;
  final String considerationPrice;
  final String descriptionofDocument;
  final String stampdutyPaidby;
  final String articleCode;

  EStampDetailsDTO({
    required this.firstparty,
    required this.secondparty,
    required this.stampDutyAmount,
    required this.considerationPrice,
    required this.descriptionofDocument,
    required this.stampdutyPaidby,
    required this.articleCode,
  });

  Map<String, dynamic> toJson() => {
        'firstparty': firstparty,
        'secondparty': secondparty,
        'stampDutyAmount': stampDutyAmount,
        'considerationPrice': considerationPrice,
        'descriptionofDocument': descriptionofDocument,
        'stampdutyPaidby': stampdutyPaidby,
        'articleCode': articleCode,
      };

  factory EStampDetailsDTO.fromJson(Map<String, dynamic> json) {
    return EStampDetailsDTO(
      firstparty: json['firstparty'] as String,
      secondparty: json['secondparty'] as String,
      stampDutyAmount: json['stampDutyAmount'] as String,
      considerationPrice: json['considerationPrice'] as String,
      descriptionofDocument: json['descriptionofDocument'] as String,
      stampdutyPaidby: json['stampdutyPaidby'] as String,
      articleCode: json['articleCode'] as String,
    );
  }
}
