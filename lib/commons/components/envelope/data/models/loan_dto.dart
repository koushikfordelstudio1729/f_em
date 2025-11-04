import 'package:em_signer_flutter/commons/components/envelope/data/models/estamp_details_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/loan_details_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/participant_entity_dto.dart';

class LoanDTO {
  final String? loanno;
  final String? snctnno;
  final String regType;
  final String state;
  final List<EStampDetailsDTO> estampdtls;
  final List<ParticipantEntityDTO> prtcptentty;
  final LoanDetailsDTO? loandtls;

  LoanDTO({
    required this.loanno,
    required this.snctnno,
    required this.regType,
    required this.state,
    required this.estampdtls,
    required this.prtcptentty,
    this.loandtls,
  });

  Map<String, dynamic> toJson() => {
        if (loanno != null) 'loanno': loanno,
        if (snctnno != null) 'snctnno': snctnno,
        'regType': regType,
        'state': state,
        'estampdtls': estampdtls.map((e) => e.toJson()).toList(),
        'prtcptentty': prtcptentty.map((e) => e.toJson()).toList(),
        if (loandtls != null) 'loandtls': loandtls!.toJson(),
      };

  // factory LoanDTO.fromJson(Map<String, dynamic> json) {
  //   return LoanDTO(
  //     loanno: json['loanno'] as String,
  //     snctnno: json['snctnno'] as String,
  //     regType: json['regType'] as String,
  //     state: json['state'] as String,
  //     estampdtls: (json['estampdtls'] as List<dynamic>)
  //         .map((e) => EStampDetailsDTO.fromJson(e as Map<String, dynamic>))
  //         .toList(),
  //     prtcptentty: (json['prtcptentty'] as List<dynamic>)
  //         .map((e) => ParticipantEntityDTO.fromJson(e as Map<String, dynamic>))
  //         .toList(),
  //     loandtls: LoanDetailsDTO.fromJson(json['loandtls']),
  //   );
  // }
}
