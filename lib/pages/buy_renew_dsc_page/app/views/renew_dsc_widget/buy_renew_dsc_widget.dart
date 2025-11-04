import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/providers/buy_renew_dsc_provider.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/email_verification/widget/terms_policy_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';

class BuyRenewDscWidget extends ConsumerStatefulWidget {
  const BuyRenewDscWidget({super.key});

  @override
  ConsumerState<BuyRenewDscWidget> createState() => _BuyRenewDscWidgetState();
}

class _BuyRenewDscWidgetState extends ConsumerState<BuyRenewDscWidget> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(buyRenewDscProvider);
    final viewModel = ref.read(buyRenewDscProvider.notifier);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(viewModel.handleBack),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTitle(),
                    const SizedBox(height: 8),
                    _buildSubtitle(),
                    const SizedBox(height: 24),
                    _buildClassInfo(),
                    const SizedBox(height: 24),
                    _buildMobileField(state.mobile, viewModel.updateMobile),
                    const SizedBox(height: 12),
                    _buildCheckbox(
                        state.isBelongsToMe, viewModel.toggleBelongsToMe),
                  ],
                ),
              ),
            ),
            _buildActionSection(state.isFormValid, viewModel.handleGetOtp),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(handleBack) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: SvgPicture.asset(AppIcons.leftArrowIcon),
            onPressed: handleBack,
          ),
        ),
      );

  Widget _buildTitle() => H1Medium(
        text: 'Buy/renew DSC',
        color: AppColors.brandNeutral900,
      );

  Widget _buildSubtitle() => B3Medium(
        text:
            'Please enter your mobile number to receive an OTP and proceed with your DSC purchase or renewal.',
        color: AppColors.brandNeutral600,
      );

  Widget _buildClassInfo() => Container(
        width: double.infinity,
        decoration: ShapeDecoration(
          color: AppColors.brandSecondary50,
          shape: DashedBorder(
            color: AppColors.brandSecondary300,
            strokeWidth: 1,
            dashWidth: 5,
            dashSpace: 3,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: B3Regular(
            text: 'Class type: Class 3   |   User type: Individual',
            color: AppColors.brandNeutral900,
          ),
        ),
      );

  Widget _buildMobileField(mobile, onMobileChanged) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B3Medium(
            text: 'Mobile*',
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 8),
          MobileTextFieldWidget(
            hintText: 'Enter mobile number',
            onTextChanged: onMobileChanged,
            initialText: mobile ?? '',
          ),
        ],
      );

  Widget _buildCheckbox(isBelongsToMe, onBelongsToMeChanged) => CustomCheckbox(
        onTap: onBelongsToMeChanged,
        isChecked: isBelongsToMe ?? false,
        text: 'This number belongs to me',
      );

  Widget _buildActionSection(isEnable, handleGetOtp) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          children: [
            const TermsPolicyWidget(),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: SolidButtonWidget(
                label: 'Get OTP',
                isEnabled: isEnable,
                labelColor: AppColors.brandPrimary50,
                backgroundColor: AppColors.brandPrimary600,
                onPressed: handleGetOtp,
              ),
            ),
            const SizedBox(height: 16),
            const FooterWidget(),
          ],
        ),
      );
}
