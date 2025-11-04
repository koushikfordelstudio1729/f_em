import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/info_card_group_entity.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart' as card_type;
import 'package:flutter/material.dart';

class DscPaymentInfoCardGroup extends StatelessWidget {
  final InfoCardGroupEntity entity;

  const DscPaymentInfoCardGroup({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var itemGroup in entity.cardGroups) ...[
          CustomInfoCard(
            items: itemGroup
                .map<card_type.InfoItem>((e) => card_type.InfoItem(
                      value: e.value,
                      label: e.label, 
                    ))
                .toList(),
            iconAsset: entity.iconAsset ?? AppIcons.infoIcon,
          ),
          const SizedBox(height: 10),
        ],
        ],
    );
  }
}
