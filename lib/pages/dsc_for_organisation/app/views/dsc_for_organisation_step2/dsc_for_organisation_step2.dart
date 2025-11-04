import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/pan_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_step2/dsc_for_organisation_step2_di.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_step2/widget/organization_info_bottomsheet.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_step2/widget/signatory_is_not_enroled_form.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DscForOrganisationStep2 extends ConsumerWidget {
  const DscForOrganisationStep2({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(organizationDetailsStep2Provider);
    final viewModel = ref.read(organizationDetailsStep2Provider.notifier);

    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 11, vertical: 5.5),
              decoration: ShapeDecoration(
                color: const Color(0xFFFFF6F1),
                shape: DashedBorder(
                  color: const Color(0xFFFDAB7A),
                  dashWidth: 5,
                  dashSpace: 6,
                  strokeWidth: 1,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: B4Medium(
                      text: 'Authorised signatory is also the applicant',
                      color: AppColors.brandNeutral900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            GestureDetector(
              onTap: () {
                openCustomBottomSheet(
                  context: context,
                  child: const OrganizationInfoBottomsheet(),
                );
              },
              child: const CustomInfoCard(
                items: [
                  InfoItem(
                      label: "Organisation name",
                      value: "Wireless Communication"),
                  InfoItem(label: "Organisation type", value: "Government/PSU"),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: ShapeDecoration(
                color: const Color(0xFFFFF6F1),
                shape: DashedBorder(
                  color: const Color(0xFFFDAB7A),
                  dashWidth: 5,
                  dashSpace: 6,
                  strokeWidth: 1,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: B4Medium(
                      text:
                          'The authorised signatory shall be Controlling/ \n Administrative Authority/ Head of \nOffice or Head of Department (HoD).',
                      color: AppColors.brandNeutral900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                B3Medium(
                    text: 'Authorised signatory PAN*',
                    color: AppColors.brandNeutral900),
                const SizedBox(width: 6),
                SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
              ],
            ),
            const SizedBox(height: 8),
            PanTextFieldWidget(
              onTextChanged: (val) => {
                viewModel.updatePan(val),
              },
              initialText: state.pan ?? '',
            ),
            const SizedBox(height: 24),
            if (state.showAdditionalFields) ...[
              const SignatoryIsNotEnroledForm(),
            ],
          ],
        ),
      ),
    );
  }
}
