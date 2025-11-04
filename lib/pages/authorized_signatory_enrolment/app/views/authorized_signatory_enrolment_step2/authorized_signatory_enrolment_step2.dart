import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/pan_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step2/authorized_signatory_enrolment_step2_di.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step2/widgets/signatory_is_not_enroled_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthorizedSignatoryEnrolmentStep2 extends ConsumerWidget {
  const AuthorizedSignatoryEnrolmentStep2({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authorizedDetailsStep2Provider);
    final viewModel = ref.read(authorizedDetailsStep2Provider.notifier);
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
              initialText: '',
            ),
            const SizedBox(height: 24),
              const SignatoryIsNotEnroledForm(),
          ],
        ),
      ),
    );
  }
}
