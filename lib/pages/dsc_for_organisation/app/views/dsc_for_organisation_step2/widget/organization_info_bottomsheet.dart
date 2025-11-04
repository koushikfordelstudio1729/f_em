import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_details_card.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:flutter/material.dart';

class OrganizationInfoBottomsheet extends StatelessWidget {
  const OrganizationInfoBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: const Column(
        children: [
          CustomInfoCard(
            items: [
              InfoItem(
                  label: "Organisation name", value: "Wireless Communication"),
              InfoItem(label: "Organisation type", value: "Government/PSU"),
            ],
          ),
          SizedBox(height: 10),
          CustomDetailsCard(
            items: [
              InfoItem(label: 'Organisation PAN', value: 'AAACFI234D'),
              InfoItem(label: 'Postal code', value: '560010'),
              InfoItem(
                label: 'Address',
                value:
                    '#42, 1st Floor, FreshDairy Foods Pvt. Ltd, Milk Colony Main Road, '
                    'Rajajinagar, Bangalore, Karnataka, India, 560010',
              ),
              InfoItem(label: 'Incorporation date', value: '14 August, 2022'),
            ],
          ),
        ],
      ),
    );
  }
}
