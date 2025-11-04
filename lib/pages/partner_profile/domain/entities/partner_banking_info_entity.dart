import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';

class PartnerBankingInfoEntity {
  final String accountNumber;
  final String ifscCode;
  final String beneficiaryName;
  final String bankName;
  final String branchName;
  final String gstin;
  final String chequeLink;
  final String panForTds;

  PartnerBankingInfoEntity({
    required this.accountNumber,
    required this.ifscCode,
    required this.beneficiaryName,
    required this.bankName,
    required this.branchName,
    required this.gstin,
    required this.chequeLink,
    required this.panForTds,
  });

  List<List<InfoItem>> toSectionedData() {
    return [
      [
        InfoItem(label: 'Account number', value: accountNumber),
        InfoItem(label: 'IFSC code', value: ifscCode),
        InfoItem(label: 'Beneficiary name', value: beneficiaryName),
      ],
      [
        InfoItem(label: 'Bank name', value: bankName),
        InfoItem(label: 'Branch name', value: branchName),
        InfoItem(label: 'GSTIN', value: gstin),
        InfoItem(label: 'Cancelled Cheque', value: chequeLink, isLink: true),
        InfoItem(label: 'PAN for TDS', value: panForTds),
      ]
    ];
  }
}
