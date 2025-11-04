import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/providers/sign_pending_requests_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class SignPendingRequestButtomSheet extends ConsumerStatefulWidget {
  const SignPendingRequestButtomSheet({
    super.key,
  });

  @override
  ConsumerState<SignPendingRequestButtomSheet> createState() =>
      _SignPendingRequestButtomSheetState();
}

class _SignPendingRequestButtomSheetState
    extends ConsumerState<SignPendingRequestButtomSheet> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(signPendingRequestsProvider);
    final viewModel = ref.read(signPendingRequestsProvider.notifier);

    final timestamp = state.selectedRequest?.timestamp;
    final formattedTimestamp = timestamp != null
        ? '${DateFormat('MMM d, y').format(timestamp)}  (${DateFormat('HH:mm:ss').format(timestamp)})'
        : 'N/A';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),
          // Application Details Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8.0),
              border:
                  Border.all(color: Colors.indigo.shade200.withOpacity(0.5)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x1C1B4BB9),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                B4Medium(
                  text: 'Application name:',
                  color: AppColors.brandNeutral600,
                ),
                const SizedBox(height: 4),
                B3Medium(
                  text: state.selectedRequest?.title ?? 'N/A',
                  color: AppColors.brandNeutral900,
                ),
                Divider(height: 24, color: Colors.black.withOpacity(0.1)),
                B4Medium(
                  text: 'Signing info:',
                  color: AppColors.brandNeutral600,
                ),
                const SizedBox(height: 4),
                B3Medium(
                  text: 'Please complete sign request on mobile',
                  color: AppColors.brandNeutral900,
                ),
                Divider(height: 24, color: Colors.black.withOpacity(0.1)),
                B4Medium(
                  text: 'Requested date & time:',
                  color: AppColors.brandNeutral600,
                ),
                const SizedBox(height: 4),
                B3Medium(
                  text: formattedTimestamp,
                  color: AppColors.brandNeutral900,
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: 'Close',
                  isEnabled: !state.isSigning,
                  onPressed: viewModel.onButtomSheetClose,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SolidButtonWidget(
                  label: 'Sign',
                  isLoading: state.isSigning,
                  onPressed:() => viewModel.onButtomSheetSign(context: context),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const FooterWidget(),
        ],
      ),
    );
  }
}
