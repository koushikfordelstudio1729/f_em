import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_field.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/authenticate_for_esign/authenticate_for_esign_provider.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/authenticate_for_esign/widgets/signed_document_preview_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthenticateForEsignPage extends ConsumerStatefulWidget {
  const AuthenticateForEsignPage({super.key});

  @override
  ConsumerState<AuthenticateForEsignPage> createState() =>
      _AuthenticateForEsignPageState();
}

class _AuthenticateForEsignPageState
    extends ConsumerState<AuthenticateForEsignPage> {
  late List<TextEditingController> kycPinControllers;
  late List<TextEditingController> certificatePasswordControllers;

  bool? _wasUsingDeviceCertificate;

  @override
  void initState() {
    super.initState();
    kycPinControllers = List.generate(4, (_) => TextEditingController());
    certificatePasswordControllers =
        List.generate(6, (_) => TextEditingController());

    for (final c in kycPinControllers) {
      c.addListener(_updatePin);
    }
    for (final c in certificatePasswordControllers) {
      c.addListener(_updateCertificatePassword);
    }
  }

  @override
  void dispose() {
    for (final c in kycPinControllers) {
      c.dispose();
    }
    for (final c in certificatePasswordControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _updatePin() {
    final pin = kycPinControllers.map((c) => c.text).join();
    Future.microtask(() {
      ref.read(authenticateForEsignProvider.notifier).updateKycPin(pin);
    });
  }

  void _updateCertificatePassword() {
    final password = certificatePasswordControllers.map((c) => c.text).join();
    Future.microtask(() {
      ref
          .read(authenticateForEsignProvider.notifier)
          .updateCertificatePassword(password);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authenticateForEsignProvider);
    final viewModel = ref.read(authenticateForEsignProvider.notifier);

    // Only defer controller clearing in post-frame to avoid setState during build
    if (_wasUsingDeviceCertificate != null &&
        _wasUsingDeviceCertificate != state.isUsingDeviceCertificate) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (state.isUsingDeviceCertificate) {
          for (final c in kycPinControllers) {
            c.clear();
          }
        } else {
          for (final c in certificatePasswordControllers) {
            c.clear();
          }
        }
      });
    }
    _wasUsingDeviceCertificate = state.isUsingDeviceCertificate;

    if (state.isLoading) {
      return const Center(
        child: ColoredBox(
          color: Colors.white,
          child: BackdropLoader(),
        ),
      );
    }

    if (state.isSingingCompleted) {
      return const SignedDocumentPreviewScreen();
    }

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        _buildBackButton(context),
                        const SizedBox(height: 16),
                        H1Medium(text: 'Authenticate for eSign'),
                        const SizedBox(height: 4),
                        B3Medium(
                          text:
                              "Use your 6 digit numeric PIN for authentication",
                          color: AppColors.brandNeutral600,
                        ),
                        const SizedBox(height: 24),
                        CustomInfoCard(
                          items: [
                            InfoItem(label: 'ASP name:', value: state.aspName),
                            InfoItem(label: 'KYC ID:', value: state.kycId),
                            InfoItem(label: 'Username:', value: state.username),
                            InfoItem(
                                label: 'Transaction ID:',
                                value: state.transactionId),
                          ],
                          iconAsset: '',
                        ),
                        const SizedBox(height: 24),
                        _buildToggleSwitch(ref),
                        const Divider(height: 40, color: Color(0x1A000000)),
                        _buildLabelWithIcon(state.isUsingDeviceCertificate
                            ? 'Enter certificate password*'
                            : 'Enter KYC PIN*'),
                        const SizedBox(height: 8),
                        _buildOtpInput(ref),
                        const Divider(height: 40, color: Color(0x1A000000)),
                        _buildLabelWithIcon('Select certificate*'),
                        const SizedBox(height: 8),
                        AlphaNumericTextfieldWidget(
                          onTextChanged: (text) {
                            viewModel.updateCertificateName(text);
                          },
                          hintText: 'Select certificate',
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomCheckbox(
                        isChecked: state.isAgreed,
                        onTap: viewModel.toggleIsAgreeed,
                        showFullText: state.isReadMoreActive,
                        showReadMore: true,
                        text: state.isReadMoreActive
                            ? "I agree to use my above information to create a KYC account with eMudhra. I will use this account for eSigning documents and transactions."
                            : "I agree to use my above information to create a KYC account with eMudhra. I will...",
                        onToggleReadMore: viewModel.toggleReadMore,
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: SolidButtonWidget(
                          label: 'Perform eSign',
                          isEnabled: viewModel.canProceed,
                          onPressed: viewModel.onProceed,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const FooterWidget(),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildOtpInput(WidgetRef ref) {
    final state = ref.watch(authenticateForEsignProvider);
    final viewModel = ref.read(authenticateForEsignProvider.notifier);

    final isUsingCert = state.isUsingDeviceCertificate;
    final otpLength = isUsingCert ? 6 : 4;
    final errorText =
        isUsingCert ? state.certificatePasswordError : state.kycPinError;
    final isHidden =
        isUsingCert ? state.isCertificatePasswordHidden : state.isKycPinHidden;
    final toggle = isUsingCert
        ? viewModel.toggleCertificatePasswordVisibility
        : viewModel.toggleKycPinVisibility;
    final initialOtp = isUsingCert ? state.certificatePassword : state.kycPin;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OtpInputField(
          otpLength: otpLength,
          obscureText: isHidden,
          initialOtp: initialOtp,
          isError: errorText.isNotEmpty,
          onOtpChanged: (otp) {
            Future.microtask(() {
              if (isUsingCert) {
                viewModel.updateCertificatePassword(otp);
              } else {
                viewModel.updateKycPin(otp);
              }
            });
          },
        ),
        if (errorText.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            errorText,
            style: const TextStyle(color: Colors.red, fontSize: 12),
          ),
        ],
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            GestureDetector(
              onTap: toggle,
              child: Row(
                children: [
                  Text(
                    isHidden ? 'Show ' : 'Hide ',
                    style: const TextStyle(
                        fontSize: 14, color: AppColors.brandPrimary600),
                  ),
                  SvgPicture.asset(
                    isHidden
                        ? AppIcons.eyeClosedIcon
                        : AppIcons.eyeOpenedIconNew,
                    width: 20,
                    height: 20,
                    colorFilter: const ColorFilter.mode(
                        AppColors.brandPrimary600, BlendMode.srcIn),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

Widget _buildToggleSwitch(WidgetRef ref) {
  final state = ref.watch(authenticateForEsignProvider);
  final viewModel = ref.read(authenticateForEsignProvider.notifier);

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      B3Medium(
        text: 'Enable to sign using device certificate',
        color: AppColors.brandNeutral900,
      ),
      CupertinoTheme(
        data: const CupertinoThemeData(primaryColor: Color(0xFF057A55)),
        child: CupertinoSwitch(
          value: state.isUsingDeviceCertificate,
          onChanged: (value) {
            viewModel.toggleDeviceCertificateUsage();
          },
          activeColor: const Color(0xFF057A55),
        ),
      ),
    ],
  );
}


  Widget _buildBackButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: SvgPicture.asset(
        AppIcons.leftArrowIcon,
        width: 24,
        height: 24,
        colorFilter:
            const ColorFilter.mode(AppColors.brandNeutral900, BlendMode.srcIn),
      ),
    );
  }

  Widget _buildLabelWithIcon(String text) {
    return Row(
      children: [
        B3Medium(text: text, color: AppColors.brandNeutral900),
        const SizedBox(width: 6),
        SvgPicture.asset(
          AppIcons.infoIcon,
          width: 16,
          height: 16,
          colorFilter: const ColorFilter.mode(
              AppColors.brandNeutral600, BlendMode.srcIn),
        ),
      ],
    );
  }
}
