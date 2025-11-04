import 'package:em_signer_flutter/commons/components/buy_dsc_request/app/providers/buy_dsc_request_provider.dart';
import 'package:em_signer_flutter/pages/bulk_dsc_request_page/app/views/widgets/certificate_type_selector.dart';
import 'package:em_signer_flutter/pages/bulk_dsc_request_page/app/views/widgets/outside_india_checkbox.dart';
import 'package:em_signer_flutter/pages/bulk_dsc_request_page/app/views/widgets/validity_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';

class BuyDscFormCard extends ConsumerWidget {
  const BuyDscFormCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewmodel = ref.read(buyDscRequestViewmodelProvider.notifier);
    final state = ref.watch(buyDscRequestViewmodelProvider);

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: AppColors.accentIndigo200),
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
          CertificateTypeSelector(
            selected: state.selectedCertType,
            options: viewmodel.certTypes,
            onChanged: viewmodel.updateCertType,
          ),
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(vertical: 24.0),
            color: Colors.black.withOpacity(0.2),
          ),
          ValiditySelector(
            selected: state.selectedValidity,
            options: viewmodel.validities,
            onChanged: viewmodel.updateValidity,
          ),
          const SizedBox(height: 12.0),
          OutsideIndiaCheckbox(
            value: state.isOutsideIndia,
            onChanged: viewmodel.toggleOutsideIndia,
          ),
        ],
      ),
    );
  }
}
