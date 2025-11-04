import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_details_card.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';

class PartnerInfoBottomSheet extends StatelessWidget {
  final List<List<InfoItem>> sectionedData;
  final String title;
  final VoidCallback onEdit;

  const PartnerInfoBottomSheet({
    super.key,
    required this.sectionedData,
    required this.title,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: onEdit,
                child: const Text(
                  'Edit details',
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (sectionedData.isNotEmpty) CustomInfoCard(items: sectionedData[0]),
          if (sectionedData.length > 1) ...[
            const SizedBox(height: 12),
            CustomDetailsCard(items: sectionedData[1]),
          ],
        ],
      ),
    );
  }
}
