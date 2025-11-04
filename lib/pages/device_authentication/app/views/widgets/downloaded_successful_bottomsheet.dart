import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/set_download_password/set_downloadPasswordProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DownloadedSuccessfulBottomsheet extends ConsumerWidget {
  const DownloadedSuccessfulBottomsheet({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 100,
            child: Image.asset(
              AppImages.iconParkSuccess,
              fit: BoxFit.contain,
            ),
          ),
          Center(
            child: H2Medium(
              text:
                  "Device certificate downloaded successfully on this mobile!",
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(
            height: 32,
          ),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: "Proceed to eSign",
              onPressed: () {
                print("Proceed to eSign button pressed");
                context.pop();
                context.pushNamed('AuthenticateForEsignPage');
              },
            ),
          ),
        ],
      ),
    );
  }
}
