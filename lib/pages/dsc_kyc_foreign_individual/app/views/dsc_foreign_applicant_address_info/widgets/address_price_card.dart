import 'package:em_signer_flutter/commons/components/radio_button/custom_radio_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_address_info/buy_dsc_foreign_address_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class AddressPriceCard extends ConsumerWidget {
  const AddressPriceCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(buyDscForeignAddressProvider);
    final viewModel = ref.read(buyDscForeignAddressProvider.notifier);
    final currencySymbol =
        state.currencySelection == CurrencyOption.usd ? '\$' : '₹';

    double getPrice(Map<CurrencyOption, double> map) =>
        map[state.currencySelection] ?? 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.accentIndigo200),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentIndigo600.withOpacity(0.11),
            offset: const Offset(0, 4),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B4Medium(text: 'Currency', color: AppColors.brandNeutral900),
          const SizedBox(height: 8),
          CustomRadioGroupWidget<CurrencyOption>(
            groupValue: state.currencySelection,
            onChanged: (value) => viewModel.updateCurrency(value!),
            options: const [
              RadioOption(value: CurrencyOption.usd, label: 'USD'),
              RadioOption(value: CurrencyOption.inr, label: 'INR'),
            ],
          ),
          const SizedBox(height: 12),
          _buildPriceRow('Certificate cost',
              '$currencySymbol${getPrice(state.certificateCostMap)}'),
          _buildPriceRow(
              'Token cost', '$currencySymbol${getPrice(state.tokenCostMap)}'),
          _buildPriceRow('Courier charges',
              '$currencySymbol${getPrice(state.courierCostMap)}'),
          _buildPriceRow(
            'Total price',
            '$currencySymbol${state.totalPrice}',
            isBold: true,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          isBold
              ? B1Bold(text: label, color: AppColors.brandNeutral900)
              : B4Medium(text: label, color: AppColors.brandNeutral600),
          isBold
              ? B1Bold(text: value, color: AppColors.brandNeutral900)
              : B4Bold(text: value, color: AppColors.brandNeutral900),
        ],
      ),
    );
  }
}
