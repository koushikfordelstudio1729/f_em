
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step3/authorized_signatory_enrolment_step3_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthorizedSignatoryEnrolmentStep3 extends ConsumerWidget {
  const AuthorizedSignatoryEnrolmentStep3({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authorizedSignatoryEnrolmentStep3Provider);
    final viewModel =
        ref.read(authorizedSignatoryEnrolmentStep3Provider.notifier);

    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                B3Medium(
                    text: 'Mobile number*', color: AppColors.brandNeutral900),
                const SizedBox(width: 6),
                SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
              ],
            ),
            const SizedBox(height: 8),
            MobileTextFieldWidget(
              countryCode: '+91',
              hintText: 'Enter mobile number',
              initialText: state.mobileNumber ?? '',
              onTextChanged: (val) => viewModel.updateMobileNumber(val),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                B3Medium(text: 'Email ID*', color: AppColors.brandNeutral900),
                const SizedBox(width: 6),
                SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
              ],
            ),
            const SizedBox(height: 8),
            EmailTextFieldWidget(
              hintText: 'Enter email address',
              initialText: state.emailAddress ?? '',
              onTextChanged: (val) => viewModel.updateEmailAddress(val),
            ),
          ],
        ),
      ),
    );
  }
}
