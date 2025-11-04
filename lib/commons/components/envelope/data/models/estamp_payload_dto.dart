import 'package:em_signer_flutter/commons/components/envelope/data/models/loan_dto.dart';

class EStampPayloadDTO {
  final LoanDTO loan;

  EStampPayloadDTO({
    required this.loan,
  });

  Map<String, dynamic> toJson() => {
        'loan': loan.toJson(),
      };

  // factory EStampPayloadDTO.fromJson(Map<String, dynamic> json) {
  //   return EStampPayloadDTO(
  //     loan: LoanDTO.fromJson(json['loan']),
  //   );
  // }
}
