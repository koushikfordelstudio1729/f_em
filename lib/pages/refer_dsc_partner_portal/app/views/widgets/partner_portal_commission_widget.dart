import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/providers/refer_dsc_partner_portal_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PartnerPortalCommissionWidget extends ConsumerWidget {
  const PartnerPortalCommissionWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(referDscPartnerPortalProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B1Medium(text: 'Your commission'),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(color: Colors.indigo.shade200.withOpacity(0.5)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1C1B4BB9),
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _priceRow('DSC price:', state.formattedCommission),
              const SizedBox(height: 8),
              _priceRow('Additional price:', state.additionalPriceText),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F0FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      AppIcons.infoIcon,
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(
                          Color(0xFF007AFF), BlendMode.srcIn),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: B3Medium(
                        text: 'Higher the price, higher the commission',
                        color: AppColors.brandNeutral600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _priceRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        B4Medium(
          text: label,
          color: AppColors.brandNeutral600,
        ),
        const SizedBox(width: 8),
        B3Medium(
          text: value,
          color: AppColors.brandNeutral900,
        ),
      ],
    );
  }
}
