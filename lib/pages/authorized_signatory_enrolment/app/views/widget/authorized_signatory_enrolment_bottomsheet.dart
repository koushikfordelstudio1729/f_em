import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/providers/authorized_signatory_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AuthorizedSignatoryEnrolmentBottomsheet extends ConsumerWidget {
  const AuthorizedSignatoryEnrolmentBottomsheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mainState = ref.watch(authorizedSignatoryProvider);
    final viewModel = ref.read(authorizedSignatoryProvider.notifier);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          H2Medium(
            text: "Are you also the applicant?",
          ),
          const SizedBox(height: 8),
          B3Medium(
            text:
                "Your PAN and details will be used for both \n signatory and applicant sections.",
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              Expanded(
                  child: SolidButtonWidget(
                      label: "No, I am not",
                      onPressed: () {
                        viewModel.goToNextStep();
                        context.pop();
                      })),
              const SizedBox(width: 12),
              Expanded(
                  child: SolidButtonWidget(
                      label: "Yes, I am",
                      onPressed: () {
                        context.pop();
                      })),
            ],
          )
        ],
      ),
    );
  }
}
