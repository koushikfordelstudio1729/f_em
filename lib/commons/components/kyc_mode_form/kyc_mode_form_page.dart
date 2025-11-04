import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/kyc_mode_form/kyc_mode_form_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/components/kyc_mode_form/widgets/kyc_option_card.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/widgets/subscriber_agreement_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class KycModeFormPage extends ConsumerStatefulWidget {
  const KycModeFormPage({super.key});

  @override
  ConsumerState<KycModeFormPage> createState() => _KycModeFormPageState();
}

class _KycModeFormPageState extends ConsumerState<KycModeFormPage> {
  final List<KycOption> kycOptions = [
    KycOption(
      id: 'aadhaar_otp',
      title: 'Aadhaar eKYC (OTP)',
      description:
          'This mode of KYC uses AADHAAR eKYC via OTP to verify your identity and only requires a video recording after this step to complete the enrolment process.',
    ),
    KycOption(
      id: 'aadhaar_faceauth',
      title: 'Aadhaar eKYC (FaceAuth)',
      description:
          'This mode of KYC uses AADHAAR eKYC via FaceAuth to verify your identity and only requires a video recording after this step to complete the enrolment process.',
    ),
    KycOption(
      id: 'aadhaar_offline',
      title: 'Aadhaar eKYC (Offline XML)',
      description:
          'This mode of KYC uses AADHAAR Offline eKYC via XML to verify your identity and only requires a video recording after this step to complete the enrolment process.',
    ),
    KycOption(
      id: 'pan',
      title: 'PAN',
      description:
          'This mode of KYC uses your PAN details to verify your identity and only requires a video recording after this step to complete the enrolment process.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(kycModeFormProvider);

    if (state.mobileNumber == null || state.email == null) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: CustomLoader(),
        ),
      );
    }
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildHeader(context),
              const SizedBox(height: 24),
              Expanded(
                child: _buildKycOptionsList(ref),
              ),
              const SizedBox(height: 20),
              _buildAuthenticateButton(state.selectedMode == null),
              const SizedBox(height: 10),
              const FooterWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final viewmodel = ref.read(kycModeFormProvider.notifier);
    final state = ref.watch(kycModeFormProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: viewmodel.onBackPressed,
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
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            H1Medium(text: "KYC mode"),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Medium(
              text: '${state.mobileNumber ?? ''} | ${state.email ?? ''}',
              color: Colors.black,
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                context.pop();
                state.onEdit?.call();
              },
              child: SvgPicture.asset(
                AppIcons.editIcon,
                width: 24.0,
                height: 24.0,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral900,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildKycOptionsList(WidgetRef re) {
    final state = ref.watch(kycModeFormProvider);
    final viewModel = ref.read(kycModeFormProvider.notifier);
    return ListView.separated(
      itemCount: kycOptions.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final option = kycOptions[index];

        return OptionCardWidget(
          id: option.id,
          title: option.title,
          description: option.description,
          selectedValue: state.selectedMode,
          onSelectionChanged: (selectedId) {
            viewModel.selectMode(selectedId);
          },
        );
      },
    );
  }

  Widget _buildAuthenticateButton(bool isDisable) {
    final viewmodel = ref.read(kycModeFormProvider.notifier);
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: SolidButtonWidget(
        onPressed: viewmodel.handleAuthentication,
        label: viewmodel.getButtonText,
        isEnabled: !isDisable,
      ),
    );
  }
}

// Keep your existing KycOption model for backward compatibility
class KycOption {
  final String id;
  final String title;
  final String description;

  KycOption({
    required this.id,
    required this.title,
    required this.description,
  });
}
