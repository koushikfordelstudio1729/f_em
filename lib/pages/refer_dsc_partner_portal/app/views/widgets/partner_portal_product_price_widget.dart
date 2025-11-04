import 'package:em_signer_flutter/commons/components/checkbox/app/views/simple_custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/providers/refer_dsc_partner_portal_provider.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class PartnerPortalProductPriceWidget extends ConsumerWidget {
  const PartnerPortalProductPriceWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(referDscPartnerPortalProvider);
    final viewModel = ref.read(referDscPartnerPortalProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            B1Medium(text: "DSC product price "),
            B1Bold(text: "₹${state.basePrice}"),
          ],
        ),
        const SizedBox(height: 12.0),
        Container(
          padding: const EdgeInsets.all(12.0),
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
              Row(
                children: [
                  SimpleCustomCheckbox(
                    isSelected: state.includeSupportServices,
                    onTap: viewModel.toggleSupportServices,
                  ),
                  const SizedBox(width: 2),
                  B3Regular(text: "Other support services"),
                  const SizedBox(width: 8),
                  SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
                ],
              ),
              if (state.includeSupportServices) ...[
                const SizedBox(height: 12.0),
                TextfieldDropdown<String>(
                  selectedItem: state.selectedSupportOption ?? '',
                  label: '',
                  hintText: "Select",
                  getDisplayText: (c) => c,
                  items: viewModel.supportOptions
                      .map((opt) => opt['label'] as String)
                      .toList(),
                  onItemSelected: viewModel.selectSupportOption,
                ),
              ],
              const SizedBox(height: 12.0),
              Row(
                children: [
                  B4Medium(text: "Total price "),
                  B3Bold(text: "₹${state.totalPrice}"),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
