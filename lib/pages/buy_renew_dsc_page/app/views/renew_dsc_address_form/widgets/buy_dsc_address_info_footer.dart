import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/components/payment/payment_failed_bottomsheet.dart';
import 'package:em_signer_flutter/commons/components/payment/widget/payment_successfull_bottomsheet.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/views/renew_dsc_address_form/renew_dsc_address_provider.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class BuyDscAddressInfoFooter extends ConsumerWidget {

  const BuyDscAddressInfoFooter({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
   final state = ref.watch(renewDscAddressProvider);
    final viewmodel = ref.read(renewDscAddressProvider.notifier);

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          B3Regular(
            text:
                'Once you pay for your certificate, you can continue to complete '
                'the enrolment process in the same session.',
            color: AppColors.brandNeutral600,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              children: [
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: B3Regular(
                    text: 'Protected by reCAPTCHA and the Google ',
                    color: AppColors.brandNeutral600,
                  ),
                ),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: B3Medium(
                    text: 'Privacy Policy ',
                    color: AppColors.brandPrimary600,
                  ),
                ),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: B3Regular(
                    text: ' and ',
                    color: AppColors.brandNeutral600,
                  ),
                ),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: B3Medium(
                    text: 'Terms of Service ',
                    color: AppColors.brandPrimary600,
                  ),
                ),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: B3Regular(
                    text: 'apply',
                    color: AppColors.brandNeutral600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              isEnabled: viewmodel.validateForm,
              label: 'Proceed to pay',
              labelColor: AppColors.brandPrimary50,
              backgroundColor: AppColors.brandPrimary600,
              onPressed: () {
                openCustomBottomSheet(
                  context: context,
                  child: PaymentFailedCustomBottomsheet(
                    onRetry: () {
                      openCustomBottomSheet(
                        context: context,
                        child: PaymentSuccessfullBottomsheet(
                          imageAsset: AppImages.iconParkSuccess,
                          title: 'Payment successful',
                          customContent: _customCard(),
                          buttonLabel: 'Continue with KYC',
                          onButtonPressed: viewmodel.handleContinueWithKyc,
                        ),
                      );
                    },
                    onTryLater: () {
                      Navigator.of(context).pop();
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          const FooterWidget(),
        ],
      ),
    );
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
