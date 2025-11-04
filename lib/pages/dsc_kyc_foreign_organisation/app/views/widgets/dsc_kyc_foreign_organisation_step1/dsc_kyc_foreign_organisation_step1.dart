import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step1/dsc_kyc_foreign_organisation_step1_di.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step1/dsc_kyc_foreign_organisation_step1_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class DscKycForeignOrganisationStep1 extends ConsumerWidget {
  const DscKycForeignOrganisationStep1({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dscKycForeignOrganisationStep1Provider);
    final viewModel = ref.read(dscKycForeignOrganisationStep1Provider.notifier);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              B3Medium(text: 'Mobile number', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          MobileTextFieldWidget(
            hintText: 'Enter mobile number',
            onTextChanged: (val) {
              viewModel.updateMobileNumber(val);
            },
            initialText: state.mobileNumber,
          ),
          const SizedBox(height: 20),
          B3Medium(text: "Organisation name*"),
          const SizedBox(height: 8),
          AlphaNumericTextfieldWidget(
            onTextChanged: (val) {
              viewModel.updateOrganisationName(val);
            },
            initialText: state.organisationName,
          ),
          if (state.showForm) const DscKycForeignOrganisationStep1Form(),
        ],
      ),
    );
  }
}
