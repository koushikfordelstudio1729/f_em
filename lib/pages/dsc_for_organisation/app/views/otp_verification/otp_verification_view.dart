import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/otp_verification/widget/credentials_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpVerificationView extends ConsumerWidget {
  const OtpVerificationView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CredentialsFormWidget(),
        ],
      ),
    );
  }
}
