import 'package:em_signer_flutter/commons/components/pdf_viewer/app/views/pdf_viewer_from_base64_new.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SubscriberAgreementContent extends ConsumerWidget {
  final ValueNotifier<bool> scrollEnabled;

  const SubscriberAgreementContent({
    super.key,
    required this.scrollEnabled,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(subscriberAgreementViewmodelProvider);
    if (state.isLoading) {
      return const LoadingView();
    }
    if (state.agreements?[state.currentAgreement - 1].base64Pages != null) {
      return PdfViewerFromBase64New(
        base64Strings:
            state.agreements![state.currentAgreement - 1].base64Pages,
        scrollEnabled: scrollEnabled,
      );
    }
    return const SizedBox.shrink();
  }
}

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}

class ErrorView extends StatelessWidget {
  final String message;

  const ErrorView({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Failed to load agreement: $message'),
    );
  }
}
