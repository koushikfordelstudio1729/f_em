import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/providers/Kyc_enrolment_verify_esign_provider.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SubscriberAgreementFooter extends ConsumerWidget {
  const SubscriberAgreementFooter({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewmodel = ref.read(subscriberAgreementViewmodelProvider.notifier);
    final state = ref.watch(subscriberAgreementViewmodelProvider);
    final parentViewModel = ref.read(kycEnrolmentVerifyEsignProvider.notifier);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          AgreementCheckbox(
            isAgreed: state.isAgreed,
            showFullText: state.showFullText,
            onAgreementChanged: viewmodel.toggleAgreement,
            onToggleReadMore: viewmodel.toggleReadMore,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: 'Cancel application',
                  onPressed: viewmodel.handleCancel,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SolidButtonWidget(
                  label: 'Agree and eSign',
                  isEnabled: state.isAgreed,
                  onPressed: viewmodel.submitAgreement,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const FooterWidget(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class AgreementCheckbox extends ConsumerWidget {
  final bool isAgreed;
  final bool showFullText;
  final VoidCallback onAgreementChanged;
  final VoidCallback onToggleReadMore;

  const AgreementCheckbox({
    super.key,
    required this.isAgreed,
    required this.showFullText,
    required this.onAgreementChanged,
    required this.onToggleReadMore,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CustomCheckbox(
      isChecked: isAgreed,
      onTap: onAgreementChanged,
      text: showFullText
          ? 'I hereby confirm that I have read and agree to the terms '
              'outlined in the Subscriber Agreement. I consent to the '
              'creation of my KYC account with eMudhra using the provided '
              'details. I commit to keeping my login information confidential.'
          : 'I hereby confirm that I have read and agree to the terms '
              'outlined in the Subscriber Agreement.',
      showReadMore: true,
      showFullText: showFullText,
      onToggleReadMore: onToggleReadMore,
    );
  }
}
