// lib/pages/authorized_signatory_enrolment/app/views/widget/video_verification_footer_wrapper.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:em_signer_flutter/commons/components/video_verification_instruction/video_verification_instruction_footer.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/providers/authorized_signatory_di.dart';

class VideoVerificationFooterWrapper extends ConsumerWidget {
  const VideoVerificationFooterWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(authorizedSignatoryProvider.notifier);

    return VideoVerificationFooter(
      onVideoSubmit: () {
        context.pop(); // Dismiss dialog/bottomsheet if open
        // @Todo: closeing the page video recoding is not stoped and this navigation is not working
        context.push('/kyc-application');
      },
    );
  }
}
