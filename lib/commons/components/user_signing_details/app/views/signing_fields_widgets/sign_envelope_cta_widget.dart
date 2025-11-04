import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class SignEnvelopeCtaWidget extends ConsumerWidget {
  final String? signature;

  const SignEnvelopeCtaWidget({super.key, this.signature});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(12),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Center aligned illustration
              Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 25),
                child: SvgPicture.asset(
                  AppImages.sendSignedEnvelopeImage,
                  width: 160,
                  height: 160,
                ),
              ),
              // Title
              H2Medium(
                text: 'Sign the envelope and send?',
                color: AppColors.brandNeutral900,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              // Description
              B3Medium(
                text:
                    'Once signed,the envelope will be sent for other participants for sign or review',
                color: AppColors.brandNeutral600,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButtonWidget(
                      label: 'Cancel',
                      onPressed: () => Navigator.pop(context),
                      labelColor: AppColors.brandNeutral900,
                      borderColor: AppColors.brandNeutral900,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SolidButtonWidget(
                      label: 'Sign & Send',
                      onPressed: () async {
                        await ref
                            .read(documentSigningPageProvider.notifier)
                            .finishSigning(context, ref, signature);
                      },
                    ),
                  ),
                ],
              ),
              // Add extra padding at the bottom for safe area
              const SizedBox(height: 8),
            ],
          ),
        ),
        if (ref.watch(documentSigningPageProvider).isLoading)
          const Positioned.fill(child: BackdropLoader()),
      ],
    );
  }
}
