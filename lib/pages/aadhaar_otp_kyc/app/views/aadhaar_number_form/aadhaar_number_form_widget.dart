import 'package:em_signer_flutter/commons/components/textfield/app/views/aadhaar_number_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'aadhaar_number_form_provider.dart';

class AadhaarNumberFormWidget extends ConsumerWidget {
  const AadhaarNumberFormWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(aadhaarNumberFormProvider);
    final viewModel = ref.read(aadhaarNumberFormProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: _buildHeader(context),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  B3Medium(text: "Aadhaar number/VID*"),
                  const SizedBox(width: 10),
                  SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
                ],
              ),
              const SizedBox(height: 8),
              AadhaarNumberTextFieldWidget(
                initialText: state.aadhaarNumber,
                hasClearTextButton: true,
                onChanged: viewModel.updateAadhaarNumber,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: SolidButtonWidget(
                  onPressed:  viewModel.submit,
                  label: "Get OTP",
                  isEnabled: state.isButtonEnabled,
                  isLoading: state.isRequesting,
                ),
              ),
              const SizedBox(height: 10),
              const FooterWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: SvgPicture.asset(
            AppIcons.leftArrowIcon,
            width: 24.0,
            height: 24.0,
            colorFilter: const ColorFilter.mode(
              AppColors.brandNeutral900,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(height: 16),
        H1Medium(text: "Aadhaar number"),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Medium(
              text: "84119 87231 | rajiv.k@emudhra.com",
              color: Colors.black,
            ),
            const SizedBox(width: 10),
            SvgPicture.asset(
              AppIcons.editIcon,
              width: 24.0,
              height: 24.0,
              colorFilter: const ColorFilter.mode(
                AppColors.brandNeutral900,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: B4Medium(
              text: 'Partner name: ASK NGO ORG - SNEHA',
              color: AppColors.brandNeutral600,
            ),
          ),
        ),
      ],
    );
  }
}
