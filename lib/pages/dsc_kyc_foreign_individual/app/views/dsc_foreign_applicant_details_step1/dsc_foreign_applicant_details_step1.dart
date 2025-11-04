import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/components/legal_disclaimer_action_dialog/legal_disclaimer_action_dialog.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_details_step1/dsc_foreign_applicant_step1_provider.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_details_step1/widgets/dsc_foreign_applicant_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class DscForeignApplicantDetailsStep1 extends ConsumerWidget {

  const DscForeignApplicantDetailsStep1({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dscForeignApplicantStep1Provider);
    final viewModel = ref.read(dscForeignApplicantStep1Provider.notifier);

    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: _buildFormContent(context, ref),
              ),
            ),
            // _buildFooter(),
            LegalDisclaimerActionDialog(
              onProceed: viewModel.onSubmit,
              isProceedEnabled: viewModel.isFormValid(),
              disclaimerText:
                  'Section 71 of IT Act stipulates that if anyone makes a misrepresentation or suppresses any material fact from the CCA or CA for obtaining any DSC such person shall be punishable with imprisonment up to 2 years or with fine up to one lakh rupees or with both.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormContent(BuildContext context, WidgetRef ref) {

    final state = ref.watch(dscForeignApplicantStep1Provider);
    final viewModel = ref.read(dscForeignApplicantStep1Provider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        B1Medium(
            text: 'Applicant information', color: AppColors.brandNeutral900),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () {
            openCustomBottomSheet(context: context, child: DscForeignApplicantBottomsheet(
              applicant: state.applicant,
              onConfirm: () {
                viewModel.onSubmit();
                Navigator.of(context).pop(); // Close the bottom sheet after submission
              },
            ));
          },
          child: CustomInfoCard(
            items: [
              InfoItem(
                label: "Name",
                value: state.applicant.name,
              ),
              InfoItem(
                label: "Email",
                value: state.applicant.email,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            B3Medium(text: 'Mobile number*', color: AppColors.brandNeutral900),
            const SizedBox(width: 6),
            SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
          ],
        ),
        const SizedBox(height: 8),
        MobileTextFieldWidget(
            initialText: state.applicant.mobile, hasClearTextButton: true, onTextChanged: viewModel.updateMobile),
      ],
    );
  }
}
