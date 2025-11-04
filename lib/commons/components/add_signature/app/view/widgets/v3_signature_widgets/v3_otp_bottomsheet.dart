import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/password_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_constants.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/environment/global_environment.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../../pages/all_envelopes/domain/entities/bulk_eign_my_signature_entity.dart';
import 'forgot_pin_web.dart';

class V3OtpBottomsheet extends ConsumerStatefulWidget {
  final FlowType flowType;
  final bool? isBulkSign;
  final List<Map<String, dynamic>>? workflowDetails;
  final BulkeSignMySignatureResponseEntity? entity;

  const V3OtpBottomsheet({
    super.key,
    this.flowType = FlowType.initiationFlow,
    this.isBulkSign = false,
    this.workflowDetails = const [],
    this.entity,
  });

  @override
  ConsumerState<V3OtpBottomsheet> createState() => _V3OtpBottomsheetState();
}

class _V3OtpBottomsheetState extends ConsumerState<V3OtpBottomsheet> {
  String selectedValue = 'SMS OTP';
  List<String> otpTypes = [
    'SMS OTP',
    // 'T-OTP',
  ];

  clearState() {
    setState(() {
      selectedValue = 'SMS OTP';
    });
  }

  void onChanged(value) {
    setState(() {
      selectedValue = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final signatureState = ref.watch(signatureProvider);
    ref.watch(documentPreviewPageProvider);

    ref.watch(globalEnvelopeProvider);

    bool isValid() {
      return signatureViewModel.isV3DetailsValid();
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      padding: const EdgeInsets.only(top: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                H3Medium(text: 'Add Signature'),
                const SizedBox(height: 28),
                if (signatureState.v3IsOtpSent)
                  _buildOtpField(ref)
                else
                  _buildSignerDetailForOtpField(ref)
              ],
            ),
          ),
          const Spacer(),
          if (signatureState.v3IsOtpSent)
            _buildAgreement(ref)
          else
            const SizedBox.shrink(),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: const Border(top: BorderSide(color: Color(0xFFEEEEEE))),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              children: [
                Expanded(
                  child: SolidButtonWidget(
                    isLoading: widget.entity == null
                        ? signatureState.isLoading
                        : false,
                    isEnabled: isEnabled(
                        widget.entity, signatureState.isLoading ? false : true),
                    label: signatureState.v3IsOtpSent
                        ? 'eSign & finish'
                        : 'Get OTP',
                    onPressed: isValid()
                        ? () {
                            print(signatureState);

                            if (!signatureState.v3IsOtpSent) {
                              if (widget.flowType != FlowType.bulkSignFlow) {
                                signatureViewModel.sendOtp(
                                    ref, widget.flowType, null);
                              } else {
                                signatureViewModel.sendOtp(
                                    ref, widget.flowType, widget.entity!);
                              }
                            } else {
                              if (widget.flowType != FlowType.bulkSignFlow) {
                                if (widget.flowType == FlowType.signingFlow) {
                                  signatureViewModel.verifyOtp(
                                    ref,
                                    context,
                                    widget.flowType,
                                    false,
                                    null,
                                    null,
                                  );
                                } else {
                                  print(
                                      ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> ");
                                  print(" perform esign v3 ");
                                  signatureViewModel.performEsignV3(
                                    context,
                                    ref,
                                    widget.flowType,
                                  );
                                }
                              } else {
                                signatureViewModel.verifyOtp(
                                    ref,
                                    context,
                                    widget.flowType,
                                    widget.isBulkSign!,
                                    widget.workflowDetails!,
                                    widget.entity!);
                              }
                            }
                          }
                        : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Column _buildAgreement(WidgetRef ref) {
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final signatureState = ref.watch(signatureProvider);

    return Column(
      children: [
        GestureDetector(
          onTap: () {
            signatureViewModel.updateV3Agreed(!signatureState.v3Agreed);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            height: 51,
            width: double.maxFinite,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  signatureState.v3Agreed
                      ? AppIcons.checkboxCheckedIcon
                      : AppIcons.checkboxUncheckedIcon,
                  height: 18,
                  width: 18,
                  colorFilter: ColorFilter.mode(
                    signatureState.v3Agreed
                        ? AppColors.brandPrimary700
                        : AppColors.brandNeutral700,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: B4Medium(
                      text:
                          'I agree to authenticate for this transaction using above credentials and continue to accept the terms and conditions under my Subscriber Agreement'),
                )
              ],
            ),
          ),
        ),
        const SizedBox(height: 6)
      ],
    );
  }

  Widget _buildSignerDetailForOtpField(WidgetRef ref) {
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final signatureState = ref.watch(signatureProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: otpTypes.asMap().entries.map(
            (entry) {
              final index = entry.key;
              final value = entry.value;
              return Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      onChanged(value);
                    },
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1,
                          child: Radio<String>(
                            value: value,
                            groupValue: selectedValue,
                            activeColor: AppColors.brandPrimary600,
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            onChanged: onChanged,
                          ),
                        ),
                        const SizedBox(width: 4),
                        B3Medium(
                          text: value,
                        ),
                      ],
                    ),
                  ),
                  // Add SizedBox only if it's not the last item
                  if (index != otpTypes.length - 1) const SizedBox(width: 28),
                ],
              );
            },
          ).toList(),
        ),
        const SizedBox(height: 20),
        B3Medium(text: 'Signer ID'),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: signatureState.v3SignerId,
          onTextChanged: (value) {
            signatureViewModel.updateV3SignerId(value);
          },
        ),
      ],
    );
  }

  Widget _buildOtpField(WidgetRef ref) {
    final signatureViewModel = ref.read(signatureProvider.notifier);
    final signatureState = ref.watch(signatureProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: 'PIN'),
        const SizedBox(height: 8),
        PasswordTextFieldWidget(
          enableValidation: false,
          initialText: signatureState.v3Pin,
          onTextChanged: (value) {
            signatureViewModel.updateV3Pin(value);
          },
          hintText: '',
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            GlobalEnvironment.apiBaseUrl =
                dotenv.env['PROD_API_BASE_URL'] ?? '';
            String? forgotUrl;
            if (GlobalEnvironment.apiBaseUrl.isNotEmpty) {
              forgotUrl = AppConstants.forgotPasswordV3Prod;
            } else {
              forgotUrl = AppConstants.forgotPasswordV3QA;
            }
            Navigator.of(context).push(MaterialPageRoute(
                builder: (context) =>
                    ForgotPINWeb(url: forgotUrl!, title: 'Forgot PIN')));
          },
          child: B3Bold(
            text: 'Forgot PIN?',
            color: AppColors.brandPrimary600,
          ),
        ),
        const SizedBox(height: 20),
        B3Medium(text: 'OTP'),
        const SizedBox(height: 8),
        PasswordTextFieldWidget(
          enableValidation: false,
          key: ValueKey('otp_field_${signatureState.v3IsOtpSent}'),
          hintText: 'Enter OTP here',
          initialText: '',
          onTextChanged: (value) {
            signatureViewModel.updateV3Otp(value);
          },
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            signatureState.isLoading ? false : true;
            signatureViewModel.sendOtp(ref, widget.flowType, null);
          },
          child: B3Bold(
            text: 'Resend OTP',
            color: signatureState.v3IsOtpResent
                ? AppColors.brandPrimary300
                : AppColors.brandPrimary600,
          ),
        ),
      ],
    );
  }

  bool isEnabled(
    BulkeSignMySignatureResponseEntity? entity,
    bool isLoading,
  ) {
    bool enabled = false;

    if (entity != null) {
      enabled = true;
    } else {
      enabled = isLoading;
    }
    return enabled;
  }
}
