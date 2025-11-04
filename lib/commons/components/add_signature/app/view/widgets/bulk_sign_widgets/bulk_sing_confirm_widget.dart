import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/v3_otp_response_entity.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/e_sign_params_dto.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../../pages/all_envelopes/domain/entities/bulk_eign_my_signature_entity.dart';

class BulkSignConfirmWidget extends ConsumerWidget {
  final String signatureImage;
  final List<Map<String, dynamic>> bulkWorkFlowDetails;
  final BulkeSignMySignatureResponseEntity? entity;
  final bool iseSignV3;
  final String? otp;
  final String? signerId;
  final String? pin;
  final V3OtpResponseEntity? v3OtpResponse;

  const BulkSignConfirmWidget(
      {super.key,
      this.otp,
      this.signerId,
      this.pin,
      this.v3OtpResponse,
      required this.signatureImage,
      required this.bulkWorkFlowDetails,
      this.entity,
      this.iseSignV3 = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(needYourSignatureListProvider);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
      child: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: SvgPicture.asset(
                        AppIcons.bulkSignConfirmIcon,
                        width: 120,
                        height: 120,
                      ),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    H2Medium(
                      text: 'Are you sure you want to sign the envelopes?',
                      color: AppColors.brandNeutral900,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 32,
                ),
                _bulk_sign_confirm_widget(context, ref),
              ],
            ),
    );
  }

  Widget _bulk_sign_confirm_widget(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 48,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: OutlinedButtonWidget(
              borderColor: AppColors.brandNeutral900,
              labelColor: AppColors.brandNeutral900,
              label: 'Cancel',
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
          const SizedBox(
            width: 12.0,
          ),
          Expanded(
              child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                if (!iseSignV3) {
                  ref
                      .read(needYourSignatureListProvider.notifier)
                      .finishBulkSign(
                          context, signatureImage, bulkWorkFlowDetails, ref);
                } else {
                  ESignParamsDto dto = ESignParamsDto(
                      authId: v3OtpResponse!.authId!,
                      nonce: v3OtpResponse!.nonce!,
                      esignVersion: 3,
                      responseCode: entity!.response!.responseCode,
                      signerId: signerId!,
                      pin: pin,
                      otpType: 'S',
                      otp: otp,
                      transactionNumber: entity!.response!.transactionNumber);
                  ref
                      .read(needYourSignatureListProvider.notifier)
                      .finishBulkSignUsingeSignV3(
                          context, bulkWorkFlowDetails, dto, ref);
                }
                //Navigator.pop(context);
                //  Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                disabledBackgroundColor: AppColors.brandPrimary300,
                backgroundColor: AppColors.brandPrimary600,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: H4Medium(
                text: 'Sign & Finish',
                color: AppColors.white,
              ),
            ),
          )),
        ],
      ),
    );
  }
}
