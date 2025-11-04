import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/password_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/providers/device_authentication_provider.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/views/widgets/downloaded_successful_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DownloadDeviceCertificatePage extends ConsumerWidget {
  const DownloadDeviceCertificatePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(deviceAuthenticationProvider);
    final viewModel = ref.read(deviceAuthenticationProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Column(
            children: [
              Image.asset(AppImages.mobilePki),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: SvgPicture.asset(
                    AppIcons.leftArrowIcon,
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      H1Medium(text: 'Download device certificate'),
                      const SizedBox(height: 4),
                      B3Medium(
                          text:
                              'Please enter the application number & password sent to your email id'),
                      const SizedBox(height: 24),
                      B3Medium(text: 'Application number*'),
                      const SizedBox(height: 8),
                      AlphaNumericTextfieldWidget(
                        onTextChanged: viewModel.updateApplicationNumber,
                        hintText: "Enter application number here",
                        initialText: state.applicationNumber,
                      ),
                      const SizedBox(height: 24),
                      B3Medium(text: 'Password*'),
                      const SizedBox(height: 8),
                      PasswordTextFieldWidget(
                        onTextChanged: viewModel.updatePassword,
                        hintText: "Enter password here",
                        initialText: state.password,
                      ),
                      if (state.errorMessage != null) ...[
                        const SizedBox(height: 16),
                        Text(
                          state.errorMessage!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: SolidButtonWidget(
                      label: 'Download certificate',
                      onPressed: state.canDownloadCertificate
                          ? () async {
                              await viewModel.downloadCertificate();
                              if (context.mounted && !state.isLoading) {
                                openCustomBottomSheet(
                                  context: context,
                                  child:
                                      const DownloadedSuccessfulBottomsheet(),
                                );
                              }
                            }
                          : null,
                      isEnabled: state.canDownloadCertificate,
                      isLoading: state.isLoading,
                      backgroundColor: state.canDownloadCertificate
                          ? AppColors.brandPrimary600
                          : AppColors.brandNeutral300,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const FooterWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
