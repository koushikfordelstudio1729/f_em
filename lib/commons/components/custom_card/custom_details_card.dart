import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomDetailsCard extends StatelessWidget {
  final List<InfoItem> items;

  const CustomDetailsCard({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.accentIndigo200.withOpacity(0.4),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.accentIndigo200,
          width: 1.2,
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items.map((item) {
          final isLast = items.indexOf(item) == items.length - 1;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              B3Medium(
                text: item.label,
                color: AppColors.brandNeutral900.withOpacity(0.5),
              ),
              const SizedBox(height: 2.0),
              if (item.isLink)
                GestureDetector(
                  onTap: () async {
                    final url = Uri.parse(item.value!);
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url,
                          mode: LaunchMode.externalApplication);
                    }
                  },
                  child: B4Bold(
                    text: item.linkText ?? 'View',
                    color: AppColors.brandPrimary600,
                  ),
                )
              else
              B4Bold(
                text: item.value,
                color: AppColors.brandNeutral900,
              ),
              if (!isLast) const SizedBox(height: 12.0),
            ],
          );
        }).toList(),
      ),
    );
  }
}
