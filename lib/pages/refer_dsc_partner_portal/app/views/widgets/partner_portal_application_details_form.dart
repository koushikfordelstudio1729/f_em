import 'package:em_signer_flutter/commons/components/textfield/app/views/alphabetic_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/providers/refer_dsc_partner_portal_provider.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PartnerPortalApplicationDetailsForm extends ConsumerWidget {

  const PartnerPortalApplicationDetailsForm({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(referDscPartnerPortalProvider);
    final viewModel = ref.read(referDscPartnerPortalProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B1Medium(text: 'Application details'),
        const SizedBox(height: 16),
        B3Medium(
          text: 'Your name*',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 8),
        AlphabeticTextfieldWidget(
          initialText: state.name,
          hintText: 'Enter your name',
          onTextChanged: (value) {
            viewModel.updateName(value);
          },
        ),
        const SizedBox(height: 16),
        B3Medium(
          text: 'Mobile*',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 8),
        MobileTextFieldWidget(
          initialText: state.mobileNumber,
          onTextChanged: (value) {
            viewModel.updateMobileNumber(value);
          },
        ),
        const SizedBox(height: 16),
        B3Medium(
          text: 'Email*',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 8),
        EmailTextFieldWidget(
          initialText: state.email,
          onTextChanged: (value) {
            viewModel.updateEmail(value);
          },
        ),
      ],
    );
  }
}

