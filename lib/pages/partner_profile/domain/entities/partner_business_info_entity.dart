import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';

class PartnerBusinessInfoEntity {
  final String gstin;
  final String organisationName;
  final String loginId;
  final String partnerType;
  final String operatorId;
  final String bpDate;

  PartnerBusinessInfoEntity({
    required this.gstin,
    required this.organisationName,
    required this.loginId,
    required this.partnerType,
    required this.operatorId,
    required this.bpDate,
  });

  List<List<InfoItem>> toSectionedData() {
    return [
      [
        InfoItem(label: 'GSTIN', value: gstin),
        InfoItem(label: 'Organisation name', value: organisationName),
        InfoItem(label: 'Login ID', value: loginId),
      ],
      [
        InfoItem(label: 'Partner type', value: partnerType),
        InfoItem(label: 'Operator ID', value: operatorId),
        InfoItem(label: 'BP date', value: bpDate),
      ]
    ];
  }
}
