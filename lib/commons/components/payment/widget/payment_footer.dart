import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/components/payment/widget/payment_successfull_bottomsheet.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class PaymentFooter<T> extends ConsumerWidget {
  final StateNotifierProvider<dynamic, T> provider;
  final bool Function(T state) isFormValidCallback;
  final VoidCallback? onPaymentSuccess;

  const PaymentFooter({
    super.key,
    required this.provider,
    required this.isFormValidCallback,
    this.onPaymentSuccess,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(provider);
    final isFormValid = isFormValidCallback(state);
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Column(
        children: [
          B3Regular(
            text:
                'Once you pay for your certificate, you can continue to complete the enrolment process in the same session.',
            color: AppColors.brandNeutral600,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 13),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.brandNeutral600,
                fontFamily: 'DM Sans',
              ),
              children: [
                const TextSpan(text: 'Protected by reCAPTCHA and the Google '),
                TextSpan(
                  text: 'Privacy Policy',
                  style: const TextStyle(
                    color: AppColors.brandPrimary600,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()..onTap = () => {},
                ),
                const TextSpan(text: ' and '),
                TextSpan(
                  text: 'Terms of Service',
                  style: const TextStyle(
                    color: AppColors.brandPrimary600,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()..onTap = () => {},
                ),
                const TextSpan(text: ' apply'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: 'Proceed to pay',
              onPressed:
                  isFormValid ? () => _handleUnderstandPressed(context) : null,
              isEnabled: isFormValid,
            ),
          ),
          const SizedBox(height: 12),
          const FooterWidget()
        ],
      ),
    );
  }

  void _handleUnderstandPressed(BuildContext context) {
    openCustomBottomSheet(
        context: context,
        child: PaymentSuccessfullBottomsheet(
          imageAsset: AppImages.iconParkSuccess,
          title: 'Payment successful',
          customContent: _customCard(),
          buttonLabel: 'Okay',
          onButtonPressed: () {
            if (onPaymentSuccess != null) {
              onPaymentSuccess!();
            } else {
              // Default behavior
              context.push('/kyc-application');
              context.pop();
            }
          },
        ));
  }

  Widget _customCard() {
    return const Column(
      children: [
        SizedBox(height: 16),
        CustomInfoCard(
          items: [
            InfoItem(label: 'Order no', value: '3557016008'),
            InfoItem(label: 'Purchase ref no', value: '3557016008'),
          ],
          iconAsset: "",
        ),
        SizedBox(height: 10),
        CustomInfoCard(
          items: [
            InfoItem(label: 'Class type', value: 'Class 3'),
            InfoItem(label: 'User type', value: 'Organisation'),
            InfoItem(label: 'Certificate type', value: 'Signature'),
            InfoItem(label: 'Validity', value: '2 years'),
          ],
          iconAsset: "",
        ),
      ],
    );
  }
}
