import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_details_card.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:flutter/material.dart';

class BankDetailsBottomsheet extends StatelessWidget {
  const BankDetailsBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: const Column(
        children: [
          CustomInfoCard(
            items: [
              InfoItem(label: 'Account number', value: '00040500277'),
              InfoItem(label: 'IFSC code', value: 'SBIN00040500277'),
              InfoItem(label: 'Beneficiary name', value: 'Rajiv S. Kakati'),
            ],
            iconAsset: "",
          ),
          SizedBox(
            height: 29,
          ),
          CustomDetailsCard(
            items: [
              InfoItem(label: 'Bank name', value: 'Bank of India'),
              InfoItem(label: 'branch name', value: 'DEOGHAR'),
              InfoItem(
                label: 'GSTIN',
                value: '29ABCDE1234F2Z5',
              ),
              InfoItem(label: 'Cancelled Cheque', value: 'View'),
              InfoItem(label: 'PAN for TDS', value: 'BRTPG2482F'),
            ],
          ),
        ],
      ),
    );
  }
}
